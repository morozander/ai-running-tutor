import 'package:material_ui/material_ui.dart';

/// The icon in a grey circle that opens a screen holding the runner back.
class HoldIcon extends StatelessWidget {
  const HoldIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: CircleAvatar(
        radius: 28,
        backgroundColor: colors.surfaceContainerHighest,
        child: Icon(icon, size: 28, color: colors.onSurface),
      ),
    );
  }
}
