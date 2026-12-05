import 'package:material_ui/material_ui.dart';

/// A failure of the whole form, announced to screen readers.
class AuthErrorText extends StatelessWidget {
  const AuthErrorText(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}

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
