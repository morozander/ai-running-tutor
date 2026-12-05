import 'package:material_ui/material_ui.dart';

import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import 'onboarding_validators.dart';
import 'step_form.dart';

/// A heart-rate figure with the date it was measured: left blank altogether, or
/// whole.
class HeartRateAnswer {
  HeartRateAnswer({int? bpm, String? measuredOn})
    : bpm = TextEditingController(text: bpm?.toString()),
      measuredOn = TextEditingController(text: measuredOn);

  final TextEditingController bpm;
  final TextEditingController measuredOn;

  bool get isGiven =>
      bpm.text.trim().isNotEmpty || measuredOn.text.trim().isNotEmpty;

  /// The figure to send. To be read once the answers have passed their rules.
  GHeartRateInput? get input => isGiven
      ? GHeartRateInput(
          (b) => b
            ..bpm = int.parse(bpm.text.trim())
            ..measuredOn = measuredOn.text.trim(),
        )
      : null;

  void dispose() {
    bpm.dispose();
    measuredOn.dispose();
  }
}

/// The two fields of one [HeartRateAnswer].
class HeartRateFields extends StatelessWidget {
  const HeartRateFields({
    required this.figure,
    required this.bpmLabel,
    required this.dateLabel,
    required this.serverField,
    required this.fields,
    super.key,
  });

  final HeartRateAnswer figure;
  final String bpmLabel;
  final String dateLabel;

  /// The name of the figure in the step's input.
  final String serverField;
  final StepFields fields;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: figure.bpm,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: bpmLabel, errorMaxLines: 3),
          validator: (value) =>
              validateHeartRate(value, figureGiven: figure.isGiven),
          forceErrorText: fields.ruleFor('$serverField.bpm'),
          onChanged: (_) => fields.changed(),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: figure.measuredOn,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            labelText: dateLabel,
            helperText: 'YYYY-MM-DD',
            errorMaxLines: 3,
          ),
          validator: (value) =>
              validateMeasurementDate(value, figureGiven: figure.isGiven),
          forceErrorText: fields.ruleFor('$serverField.measuredOn'),
          onChanged: (_) => fields.changed(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
