import 'package:material_ui/material_ui.dart';

/// One question that may be left unanswered, picked from a drop-down.
class OptionalChoiceField<T extends Object> extends StatelessWidget {
  const OptionalChoiceField({
    required this.label,
    required this.choices,
    required this.initialValue,
    required this.onChanged,
    this.helperText,
    this.validator,
    this.forceErrorText,
    super.key,
  });

  final String label;

  /// Each choice with its label, in the order shown, below "No answer".
  final Map<T, String> choices;

  /// Null while the question is unanswered.
  final T? initialValue;

  /// Takes null when the runner withdraws their answer.
  final ValueChanged<T?> onChanged;
  final String? helperText;
  final FormFieldValidator<T>? validator;
  final String? forceErrorText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<T?>(
        initialValue: initialValue,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          helperText: helperText,
          helperMaxLines: 3,
          errorMaxLines: 3,
        ),
        items: [
          DropdownMenuItem<T?>(child: const Text('No answer')),
          for (final MapEntry(:key, :value) in choices.entries)
            DropdownMenuItem<T?>(value: key, child: Text(value)),
        ],
        onChanged: onChanged,
        validator: validator,
        forceErrorText: forceErrorText,
      ),
    );
  }
}
