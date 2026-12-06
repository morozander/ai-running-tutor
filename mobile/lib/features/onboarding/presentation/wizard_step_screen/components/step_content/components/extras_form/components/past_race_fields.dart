import 'package:material_ui/material_ui.dart';

import '../../../../../../../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../../../../../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../../../../../../onboarding_save_controller.dart';
import '../../../../../../../model/onboarding_validators.dart';
import 'optional_choice_field.dart';
import '../../question_group.dart';
import '../../../../../../../model/race.dart';
import '../../../../../../step_form.dart';

/// A past race as the runner has it: left blank altogether, or whole.
class PastRaceAnswer {
  PastRaceAnswer(GOnboardingFields_profile_pastRace? saved)
    : distance = saved?.distance,
      time = TextEditingController(
        text: saved == null ? null : formatRaceTime(saved.timeSeconds),
      ),
      date = TextEditingController(text: saved?.date);

  GRaceDistance? distance;
  final TextEditingController time;
  final TextEditingController date;

  bool get isGiven =>
      distance != null ||
      time.text.trim().isNotEmpty ||
      date.text.trim().isNotEmpty;

  /// The race to send. To be read once the answers have passed their rules.
  PastRace? get answer => isGiven
      ? (
          distance: distance!,
          timeSeconds: parseRaceTime(time.text)!,
          date: date.text.trim(),
        )
      : null;

  void dispose() {
    time.dispose();
    date.dispose();
  }
}

/// A race the runner has run.
class PastRaceFields extends StatelessWidget {
  const PastRaceFields({required this.race, required this.fields, super.key});

  final PastRaceAnswer race;
  final StepFields fields;

  @override
  Widget build(BuildContext context) {
    return QuestionGroup(
      legend: 'A race you have run',
      errorText: null,
      children: [
        OptionalChoiceField<GRaceDistance>(
          label: 'Past race distance',
          choices: {
            for (final MapEntry(:key, :value) in raceDistances.entries)
              key: value.label,
          },
          initialValue: race.distance,
          validator: (distance) =>
              validatePastRaceDistance(distance, raceGiven: race.isGiven),
          forceErrorText: fields.ruleFor('pastRace.distance'),
          onChanged: (distance) {
            fields.changed();
            race.distance = distance;
          },
        ),
        TextFormField(
          controller: race.time,
          keyboardType: TextInputType.datetime,
          decoration: const InputDecoration(
            labelText: 'Past race time (h:mm:ss)',
            errorMaxLines: 3,
          ),
          validator: (value) => validatePastRaceTime(
            value,
            distance: race.distance,
            raceGiven: race.isGiven,
          ),
          forceErrorText: fields.ruleFor('pastRace.timeSeconds'),
          onChanged: (_) => fields.changed(),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: race.date,
          keyboardType: TextInputType.datetime,
          decoration: const InputDecoration(
            labelText: 'Past race date',
            helperText: 'YYYY-MM-DD',
            errorMaxLines: 3,
          ),
          validator: (value) =>
              validatePastRaceDate(value, raceGiven: race.isGiven),
          forceErrorText: fields.ruleFor('pastRace.date'),
          onChanged: (_) => fields.changed(),
        ),
      ],
    );
  }
}
