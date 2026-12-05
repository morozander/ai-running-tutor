import 'package:material_ui/material_ui.dart';

/// Shows progress and can't be pressed again while [busy].
class SubmitButton extends StatelessWidget {
  const SubmitButton({
    required this.label,
    required this.busyLabel,
    required this.busy,
    required this.onPressed,
    super.key,
  });

  final String label;

  /// Read out in place of [label] while [busy].
  final String busyLabel;
  final bool busy;

  /// Null disables the button without showing progress.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                semanticsLabel: busyLabel,
              ),
            )
          : Text(label),
    );
  }
}
