import 'package:material_ui/material_ui.dart';

import '../../../../../../../core/widgets/form_error_text.dart';

/// Controls that answer one question together: what it asks, and below them what
/// is wrong with the answer.
class QuestionGroup extends StatelessWidget {
  const QuestionGroup({
    required this.legend,
    required this.errorText,
    required this.children,
    super.key,
  });

  final String legend;

  /// Null while there is nothing wrong.
  final String? errorText;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(legend, style: Theme.of(context).textTheme.titleSmall),
            ...children,
            if (errorText case final message?) FormErrorText(message),
          ],
        ),
      ),
    );
  }
}
