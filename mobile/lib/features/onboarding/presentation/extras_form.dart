import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../data/__generated__/finish_onboarding.req.gql.dart';
import '../data/__generated__/save_extras.req.gql.dart';
import 'heart_rate_fields.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';
import 'optional_choice_field.dart';
import 'past_race_fields.dart';
import 'question_group.dart';
import 'step_form.dart';
import 'weekdays.dart';

const _yesNo = {true: 'Yes', false: 'No'};

/// Perceived aerobic comfort, whose two ends have words.
const _comfortChoices = {
  1: '1: could chat all day',
  2: '2',
  3: '3',
  4: '4',
  5: '5: only a few words at a time',
};

const _monitorNote =
    'We recommend a heart-rate monitor, so that your training can use '
    'heart-rate zones.';

/// The names of the step's input fields that a question here can show a refusal
/// of.
const _serverFields = {
  'pastRace.distance',
  'pastRace.timeSeconds',
  'pastRace.date',
  'cooperResultMetres',
  'longRunDay',
  'hasCrossTrainingAccess',
  'perceivedAerobicComfort',
  'hasHeartRateMonitor',
  'lactateThresholdHeartRate.bpm',
  'lactateThresholdHeartRate.measuredOn',
  'measuredMaxHeartRate.bpm',
  'measuredMaxHeartRate.measuredOn',
};

/// The optional facts, and Finish.
class ExtrasForm extends StatefulWidget {
  const ExtrasForm({required this.onboarding, super.key});

  final GOnboardingFields onboarding;

  @override
  State<ExtrasForm> createState() => _ExtrasFormState();
}

class _ExtrasFormState extends State<ExtrasForm> {
  late final _profile = widget.onboarding.profile;
  late final _race = PastRaceAnswer(_profile?.pastRace);
  late final _cooper = TextEditingController(
    text: _profile?.cooperResultMetres?.toString(),
  );

  /// The days the runner can train, in week order.
  late final _availableDays = {
    for (final MapEntry(:key, :value) in weekdayNames.entries)
      if ([...?_profile?.availability].any((entry) => entry.day == key))
        key: value,
  };
  late GWeekday? _longRunDay = _availableDays.containsKey(_profile?.longRunDay)
      ? _profile?.longRunDay
      : null;
  late var _crossTraining = _profile?.hasCrossTrainingAccess;
  late var _comfort = _profile?.perceivedAerobicComfort;
  late var _hasMonitor = _profile?.hasHeartRateMonitor;
  late final _threshold = HeartRateAnswer(
    bpm: _profile?.lactateThresholdHeartRate?.bpm,
    measuredOn: _profile?.lactateThresholdHeartRate?.measuredOn,
  );
  late final _maximum = HeartRateAnswer(
    bpm: _profile?.measuredMaxHeartRate?.bpm,
    measuredOn: _profile?.measuredMaxHeartRate?.measuredOn,
  );

  @override
  void dispose() {
    _race.dispose();
    _cooper.dispose();
    _threshold.dispose();
    _maximum.dispose();
    super.dispose();
  }

  /// The step as answered. A question left blank is left out, which clears it.
  GSaveExtrasReq _extras() {
    final cooper = _cooper.text.trim();
    return GSaveExtrasReq(
      (b) => b.vars.input
        ..pastRace = _race.input?.toBuilder()
        ..cooperResultMetres = cooper.isEmpty ? null : int.parse(cooper)
        ..longRunDay = _longRunDay
        ..hasCrossTrainingAccess = _crossTraining
        ..perceivedAerobicComfort = _comfort
        ..hasHeartRateMonitor = _hasMonitor
        ..lactateThresholdHeartRate = _threshold.input?.toBuilder()
        ..measuredMaxHeartRate = _maximum.input?.toBuilder(),
    );
  }

  /// The answers are saved first, since no step is accepted after Finish.
  Future<bool> _send(OnboardingSaveController save) async {
    final saved = await save.save(_extras(), (data) => data.saveExtras);
    // A runner who left the step meanwhile has not asked to finish from here.
    if (!saved || !mounted) return false;
    return save.save(GFinishOnboardingReq(), (data) => data.finishOnboarding);
  }

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.extras,
      submitLabel: 'Finish',
      hasPlaceFor: _serverFields.contains,
      send: _send,
      questions: (fields) => [
        const Text(
          'Everything here is optional. Leave blank what you would rather skip.',
        ),
        const SizedBox(height: 16),
        PastRaceFields(race: _race, fields: fields),
        TextFormField(
          controller: _cooper,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Cooper test result (metres)',
            errorMaxLines: 3,
          ),
          validator: validateCooperResult,
          forceErrorText: fields.ruleFor('cooperResultMetres'),
          onChanged: (_) => fields.changed(),
        ),
        const SizedBox(height: 16),
        OptionalChoiceField<GWeekday>(
          label: 'Long-run day',
          choices: _availableDays,
          initialValue: _longRunDay,
          forceErrorText: fields.ruleFor('longRunDay'),
          onChanged: (day) {
            fields.changed();
            _longRunDay = day;
          },
        ),
        OptionalChoiceField<bool>(
          label: 'Access to cross-training',
          choices: _yesNo,
          initialValue: _crossTraining,
          forceErrorText: fields.ruleFor('hasCrossTrainingAccess'),
          onChanged: (answer) {
            fields.changed();
            _crossTraining = answer;
          },
        ),
        OptionalChoiceField<int>(
          label: 'How your usual easy run feels',
          choices: _comfortChoices,
          initialValue: _comfort,
          forceErrorText: fields.ruleFor('perceivedAerobicComfort'),
          onChanged: (rating) {
            fields.changed();
            _comfort = rating;
          },
        ),
        QuestionGroup(
          legend: 'Heart rate',
          errorText: null,
          children: [
            OptionalChoiceField<bool>(
              label: 'Heart-rate monitor',
              choices: _yesNo,
              initialValue: _hasMonitor,
              helperText: _hasMonitor == false ? _monitorNote : null,
              forceErrorText: fields.ruleFor('hasHeartRateMonitor'),
              onChanged: (answer) {
                fields.changed();
                setState(() => _hasMonitor = answer);
              },
            ),
            HeartRateFields(
              figure: _threshold,
              bpmLabel: 'Lactate-threshold heart rate (bpm)',
              dateLabel: 'Lactate-threshold date measured',
              serverField: 'lactateThresholdHeartRate',
              fields: fields,
            ),
            HeartRateFields(
              figure: _maximum,
              bpmLabel: 'Measured maximum heart rate (bpm)',
              dateLabel: 'Maximum heart rate date measured',
              serverField: 'measuredMaxHeartRate',
              fields: fields,
            ),
          ],
        ),
      ],
    );
  }
}
