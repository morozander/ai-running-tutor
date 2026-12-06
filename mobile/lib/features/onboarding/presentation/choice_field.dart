import 'package:material_ui/material_ui.dart';

import 'choice_card.dart';
import 'question_group.dart';

/// One question answered by picking one of a few choices, all on show.
class ChoiceField<T> extends StatelessWidget {
  const ChoiceField({
    required this.legend,
    required this.choices,
    required this.initialValue,
    required this.onChanged,
    this.validator,
    this.forceErrorText,
    super.key,
  });

  final String legend;

  /// Each choice with its label, in the order shown.
  final Map<T, String> choices;

  /// Null while the question is unanswered.
  final T? initialValue;
  final ValueChanged<T> onChanged;
  final FormFieldValidator<T>? validator;
  final String? forceErrorText;

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      initialValue: initialValue,
      validator: validator,
      forceErrorText: forceErrorText,
      builder: (field) => RadioGroup<T>(
        groupValue: field.value,
        onChanged: (value) {
          if (value == null) return;
          field.didChange(value);
          onChanged(value);
        },
        child: QuestionGroup(
          legend: legend,
          errorText: field.errorText,
          children: [
            for (final MapEntry(:key, :value) in choices.entries)
              ChoiceCard(
                selected: field.value == key,
                child: RadioListTile<T>(
                  value: key,
                  title: Text(value),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
