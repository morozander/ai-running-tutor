import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../data/__generated__/save_health.req.gql.dart';
import 'choice_field.dart';
import 'injury_list.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'step_form.dart';

enum _History { none, named }

/// The runner's past injuries, in their own words, and the pain they have now.
class HealthForm extends StatefulWidget {
  const HealthForm({
    required this.onboarding,
    required this.onSaved,
    super.key,
  });

  final GOnboardingFields onboarding;
  final VoidCallback onSaved;

  @override
  State<HealthForm> createState() => _HealthFormState();
}

class _HealthFormState extends State<HealthForm> {
  /// Null until the runner answers: neither is assumed.
  late _History? _history = switch (widget.onboarding.profile?.injuryHistory) {
    null => null,
    final history => history.noPastInjuries ? _History.none : _History.named,
  };
  late var _pain = widget.onboarding.profile?.currentPain;

  /// One name each. Empty unless the history is [_History.named].
  late final _injuries = [
    for (final name
        in widget.onboarding.profile?.injuryHistory?.injuries.toList() ??
            const <String>[])
      TextEditingController(text: name),
  ];

  @override
  void dispose() {
    for (final controller in _injuries) {
      controller.dispose();
    }
    super.dispose();
  }

  void _add() => setState(() => _injuries.add(TextEditingController()));

  void _remove(TextEditingController controller) {
    setState(() => _injuries.remove(controller));
    // Its field lets go of it in the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
  }

  /// The list follows the answer: one empty name to fill in, or nothing.
  void _choose(_History history) {
    setState(() => _history = history);
    if (history == _History.none) {
      for (final controller in _injuries.toList()) {
        _remove(controller);
      }
    } else if (_injuries.isEmpty) {
      _add();
    }
  }

  Future<bool> _send(OnboardingSaveController save) => save.save(
    GSaveHealthReq((b) {
      b.vars.input
        ..noPastInjuries = _history == _History.none
        ..currentPain = _pain;
      b.vars.input.injuries.replace([
        for (final controller in _injuries) controller.text.trim(),
      ]);
    }),
    (data) => data.saveHealth,
  );

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.health,
      submitLabel: 'Continue',
      hasPlaceFor: const {'noPastInjuries', 'injuries', 'currentPain'}.contains,
      send: _send,
      onSaved: widget.onSaved,
      questions: (fields) => [
        ChoiceField<_History>(
          legend: 'Past injuries',
          choices: const {
            _History.none: 'No past injuries',
            _History.named: 'I have had an injury',
          },
          initialValue: _history,
          validator: (value) =>
              value == null ? 'Say whether you have had an injury.' : null,
          forceErrorText: fields.ruleFor('noPastInjuries'),
          onChanged: (history) {
            fields.changed();
            _choose(history);
          },
        ),
        InjuryList(
          names: _injuries,
          errorText: fields.ruleFor('injuries'),
          onChanged: fields.changed,
          onAdd: () {
            fields.changed();
            _add();
          },
          onRemove: (controller) {
            fields.changed();
            _remove(controller);
          },
        ),
        ChoiceField<GCurrentPain>(
          legend: 'Pain now',
          choices: const {
            GCurrentPain.NONE: 'No pain',
            GCurrentPain.NIGGLE: 'A niggle',
            GCurrentPain.SHARP: 'Sharp pain',
          },
          initialValue: _pain,
          validator: (value) =>
              value == null ? 'Say whether you have pain now.' : null,
          forceErrorText: fields.ruleFor('currentPain'),
          onChanged: (pain) {
            fields.changed();
            setState(() => _pain = pain);
          },
        ),
      ],
    );
  }
}
