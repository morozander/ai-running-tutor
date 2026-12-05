import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../data/__generated__/save_goal.req.gql.dart';
import 'choice_field.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';
import 'race.dart';
import 'step_form.dart';

/// What the runner wants, and what the chosen track needs to know about it.
class GoalForm extends StatefulWidget {
  const GoalForm({required this.onboarding, required this.onSaved, super.key});

  final GOnboardingFields onboarding;
  final VoidCallback onSaved;

  @override
  State<GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends State<GoalForm> {
  late var _track = widget.onboarding.profile?.goalTrack;
  late var _distance = widget.onboarding.profile?.raceDistance;
  late final _targetTime = TextEditingController(
    text: switch (widget.onboarding.profile?.targetTimeSeconds) {
      null => null,
      final seconds => formatRaceTime(seconds),
    },
  );
  late final _date = TextEditingController(
    text: widget.onboarding.profile?.goalDate,
  );

  /// True for a track that aims at a race distance, and so may have a date.
  bool get _aimsAtRace => _track == GGoalTrack.FINISH_LINE || _aimsAtTime;

  bool get _aimsAtTime => _track == GGoalTrack.PERFORMANCE;

  @override
  void dispose() {
    _targetTime.dispose();
    _date.dispose();
    super.dispose();
  }

  /// Only the answers the chosen track uses are sent, which clears the rest.
  Future<bool> _send(OnboardingSaveController save) {
    final date = _date.text.trim();
    return save.save(
      GSaveGoalReq(
        (b) => b.vars.input
          ..goalTrack = _track
          ..raceDistance = _aimsAtRace ? _distance : null
          ..targetTimeSeconds = _aimsAtTime
              ? parseRaceTime(_targetTime.text)
              : null
          ..goalDate = _aimsAtRace && date.isNotEmpty ? date : null,
      ),
      (data) => data.saveGoal,
    );
  }

  bool _hasPlaceFor(String field) => switch (field) {
    'goalTrack' => true,
    'raceDistance' || 'goalDate' => _aimsAtRace,
    'targetTimeSeconds' => _aimsAtTime,
    _ => false,
  };

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.goal,
      submitLabel: 'Continue',
      hasPlaceFor: _hasPlaceFor,
      send: _send,
      onSaved: widget.onSaved,
      questions: (fields) => [
        ChoiceField<GGoalTrack>(
          legend: 'What do you want?',
          choices: const {
            GGoalTrack.FINISH_LINE: 'Finish a race',
            GGoalTrack.PERFORMANCE: 'Run a target time',
            GGoalTrack.LONGEVITY: 'Keep a running habit',
          },
          initialValue: _track,
          validator: (value) => value == null ? 'Choose what you want.' : null,
          forceErrorText: fields.ruleFor('goalTrack'),
          onChanged: (track) {
            fields.changed();
            setState(() => _track = track);
          },
        ),
        if (_aimsAtRace)
          ChoiceField<GRaceDistance>(
            key: const ValueKey('raceDistance'),
            legend: 'Race distance',
            choices: {
              for (final MapEntry(:key, :value) in raceDistances.entries)
                key: value.label,
            },
            initialValue: _distance,
            validator: (value) =>
                value == null ? 'Choose a race distance.' : null,
            forceErrorText: fields.ruleFor('raceDistance'),
            onChanged: (distance) {
              fields.changed();
              setState(() => _distance = distance);
            },
          ),
        if (_aimsAtTime)
          Padding(
            key: const ValueKey('targetTime'),
            padding: const EdgeInsets.only(bottom: 16),
            child: TextFormField(
              controller: _targetTime,
              keyboardType: TextInputType.datetime,
              decoration: const InputDecoration(
                labelText: 'Target time (h:mm:ss)',
                errorMaxLines: 3,
              ),
              validator: (value) => validateTargetTime(value, _distance),
              forceErrorText: fields.ruleFor('targetTimeSeconds'),
              onChanged: (_) => fields.changed(),
            ),
          ),
        if (_aimsAtRace)
          TextFormField(
            key: const ValueKey('goalDate'),
            controller: _date,
            keyboardType: TextInputType.datetime,
            decoration: InputDecoration(
              labelText: _aimsAtTime
                  ? 'Race or time-trial date (optional)'
                  : 'Race date (optional)',
              helperText: 'YYYY-MM-DD',
              errorMaxLines: 3,
            ),
            validator: validateGoalDate,
            forceErrorText: fields.ruleFor('goalDate'),
            onChanged: (_) => fields.changed(),
          ),
      ],
    );
  }
}
