import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../data/__generated__/save_running_now.req.gql.dart';
import 'choice_field.dart';
import 'distance.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';
import 'step_form.dart';

/// How the runner gives their weekly running.
enum _Measure { distance, time }

/// What the runner runs now: weekly, as a distance or a time, and at once.
class RunningNowForm extends StatefulWidget {
  const RunningNowForm({
    required this.onboarding,
    required this.onSaved,
    super.key,
  });

  final GOnboardingFields onboarding;
  final VoidCallback onSaved;

  @override
  State<RunningNowForm> createState() => _RunningNowFormState();
}

class _RunningNowFormState extends State<RunningNowForm> {
  late var _unit =
      widget.onboarding.profile?.distanceUnit ?? GDistanceUnit.KILOMETRES;
  late var _measure = widget.onboarding.profile?.weeklyMinutes == null
      ? _Measure.distance
      : _Measure.time;

  /// Holds the distance or the time, whichever [_measure] says.
  late final _volume = TextEditingController(text: _savedVolume());
  late final _longestEasy = TextEditingController(
    text: widget.onboarding.profile?.longestEasyMinutes?.toString(),
  );

  String? _savedVolume() {
    final profile = widget.onboarding.profile;
    if (profile?.weeklyMinutes case final minutes?) return '$minutes';
    final metres = profile?.weeklyDistanceMetres;
    return metres == null ? null : fromMetres(metres, _unit);
  }

  bool get _isTimed => _measure == _Measure.time;

  @override
  void dispose() {
    _volume.dispose();
    _longestEasy.dispose();
    super.dispose();
  }

  Future<bool> _send(OnboardingSaveController save) {
    final volume = _volume.text.trim();
    return save.save(
      GSaveRunningNowReq((b) {
        final input = b.vars.input
          ..distanceUnit = _unit
          ..longestEasyMinutes = int.parse(_longestEasy.text.trim());
        if (_isTimed) {
          input.weeklyMinutes = int.parse(volume);
        } else {
          input.weeklyDistanceMetres = toMetres(double.parse(volume), _unit);
        }
      }),
      (data) => data.saveRunningNow,
    );
  }

  @override
  Widget build(BuildContext context) {
    final unitName = _unit == GDistanceUnit.MILES ? 'miles' : 'km';
    return StepForm(
      step: OnboardingStep.runningNow,
      submitLabel: 'Continue',
      hasPlaceFor: const {
        'weeklyDistanceMetres',
        'weeklyMinutes',
        'longestEasyMinutes',
      }.contains,
      send: _send,
      onSaved: widget.onSaved,
      questions: (fields) => [
        ChoiceField<GDistanceUnit>(
          legend: 'Distance unit',
          choices: const {
            GDistanceUnit.KILOMETRES: 'Kilometres',
            GDistanceUnit.MILES: 'Miles',
          },
          initialValue: _unit,
          onChanged: (unit) {
            fields.changed();
            setState(() => _unit = unit);
          },
        ),
        ChoiceField<_Measure>(
          legend: 'Give your weekly running as',
          choices: const {_Measure.distance: 'Distance', _Measure.time: 'Time'},
          initialValue: _measure,
          onChanged: (measure) {
            fields.changed();
            setState(() => _measure = measure);
          },
        ),
        TextFormField(
          controller: _volume,
          keyboardType: TextInputType.numberWithOptions(decimal: !_isTimed),
          decoration: InputDecoration(
            labelText: _isTimed
                ? 'Weekly time (minutes)'
                : 'Weekly distance ($unitName)',
            helperText: 'Zero if you do not run yet.',
            errorMaxLines: 3,
          ),
          validator: (value) =>
              validateWeeklyVolume(value, isTimed: _isTimed, unit: _unit),
          forceErrorText:
              fields.ruleFor('weeklyDistanceMetres') ??
              fields.ruleFor('weeklyMinutes'),
          onChanged: (_) => fields.changed(),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _longestEasy,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Longest continuous easy time (minutes)',
            errorMaxLines: 3,
          ),
          validator: (value) => validateLongestEasyMinutes(
            value,
            weeklyMinutes: _isTimed ? _volume.text : null,
          ),
          forceErrorText: fields.ruleFor('longestEasyMinutes'),
          onChanged: (_) => fields.changed(),
          onFieldSubmitted: (_) => fields.submit(),
        ),
      ],
    );
  }
}
