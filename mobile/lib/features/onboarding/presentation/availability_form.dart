import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import 'choice_card.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';
import 'question_group.dart';
import 'step_form.dart';
import 'weekdays.dart';

/// How the server names a refused time limit: by its place in the input.
final _refusedLimit = RegExp(r'^days\.(\d+)\.minutes$');

/// The days the runner can train, each with its time limit.
class AvailabilityForm extends StatefulWidget {
  const AvailabilityForm({
    required this.onboarding,
    required this.onSaved,
    super.key,
  });

  final GOnboardingFields onboarding;
  final VoidCallback onSaved;

  @override
  State<AvailabilityForm> createState() => _AvailabilityFormState();
}

class _AvailabilityFormState extends State<AvailabilityForm> {
  late final _saved = {
    for (final entry in [...?widget.onboarding.profile?.availability])
      entry.day: entry.minutes,
  };
  late final _chosen = <GWeekday>{..._saved.keys};

  /// What was typed for each day. Only the chosen days' count.
  late final _minutes = {
    for (final day in weekdayNames.keys)
      day: TextEditingController(text: _saved[day]?.toString()),
  };

  /// The days of the last input sent, in its order.
  var _sent = <GWeekday>[];

  @override
  void dispose() {
    for (final controller in _minutes.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<bool> _send(OnboardingSaveController save) {
    _sent = weekdayNames.keys.where(_chosen.contains).toList();
    return save.saveAvailability([
      for (final day in _sent)
        (day: day, minutes: int.parse(_minutes[day]!.text.trim())),
    ]);
  }

  /// The day whose limit the server named [serverField].
  GWeekday? _dayRefused(String serverField) {
    final place = _refusedLimit.firstMatch(serverField)?.group(1);
    return place == null ? null : _sent.elementAtOrNull(int.parse(place));
  }

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.availability,
      submitLabel: 'Continue',
      hasPlaceFor: (field) => field == 'days' || _dayRefused(field) != null,
      send: _send,
      onSaved: widget.onSaved,
      questions: (fields) {
        final refused = fields.refused;
        final refusedDay = refused == null ? null : _dayRefused(refused.field);
        return [
          FormField<void>(
            validator: (_) =>
                _chosen.isEmpty ? 'Pick at least one day you can train.' : null,
            forceErrorText: fields.ruleFor('days'),
            builder: (group) => QuestionGroup(
              legend: 'Days you can train',
              errorText: group.errorText,
              children: [
                for (final MapEntry(key: day, value: name)
                    in weekdayNames.entries) ...[
                  ChoiceCard(
                    selected: _chosen.contains(day),
                    child: Column(
                      children: [
                        CheckboxListTile(
                          value: _chosen.contains(day),
                          title: Text(name),
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          onChanged: (ticked) {
                            fields.changed();
                            setState(
                              () => ticked ?? false
                                  ? _chosen.add(day)
                                  : _chosen.remove(day),
                            );
                          },
                        ),
                        if (_chosen.contains(day))
                          Padding(
                            key: ValueKey(day),
                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                            child: TextFormField(
                              controller: _minutes[day],
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: '$name time limit (minutes)',
                                errorMaxLines: 3,
                              ),
                              validator: validateDayMinutes,
                              forceErrorText: day == refusedDay
                                  ? refused!.message
                                  : null,
                              onChanged: (_) => fields.changed(),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ];
      },
    );
  }
}
