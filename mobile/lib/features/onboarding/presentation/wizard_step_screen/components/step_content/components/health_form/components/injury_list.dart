import 'package:material_ui/material_ui.dart';

import '../../../../../../../../../core/widgets/form_error_text.dart';
import '../../../../../../../model/onboarding_validators.dart';

/// The injuries the runner names, and what the server refused of the list as a
/// whole.
class InjuryList extends StatelessWidget {
  const InjuryList({
    required this.names,
    required this.errorText,
    required this.onChanged,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  /// One controller for each injury, in the order named.
  final List<TextEditingController> names;
  final String? errorText;
  final VoidCallback onChanged;
  final VoidCallback onAdd;
  final ValueChanged<TextEditingController> onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, name) in names.indexed)
          Padding(
            key: ObjectKey(name),
            padding: const EdgeInsets.only(bottom: 8),
            child: TextFormField(
              controller: name,
              decoration: InputDecoration(
                labelText: 'Injury ${index + 1}',
                helperText: 'In your own words',
                errorMaxLines: 3,
                // The only name can't be removed: answer "none" instead.
                suffixIcon: names.length > 1
                    ? IconButton(
                        tooltip: 'Remove injury ${index + 1}',
                        icon: const Icon(Icons.close),
                        onPressed: () => onRemove(name),
                      )
                    : null,
              ),
              validator: validateInjuryName,
              onChanged: (_) => onChanged(),
            ),
          ),
        if (names.isNotEmpty && names.length < maxInjuries)
          OutlinedButton(
            onPressed: onAdd,
            child: const Text('Add another injury'),
          ),
        if (errorText case final message?) FormErrorText(message),
        const SizedBox(height: 16),
      ],
    );
  }
}
