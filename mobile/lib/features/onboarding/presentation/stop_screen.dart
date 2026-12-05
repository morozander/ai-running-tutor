import 'package:material_ui/material_ui.dart';

import '../../../core/auth/sign_out_button.dart';

/// Takes the wizard's place while sharp pain is reported. It names no cause and
/// clears nobody to run.
class StopScreen extends StatelessWidget {
  const StopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Running Tutor'),
        actions: const [SignOutButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Stop running and see a clinician',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text('You reported sharp pain.'),
          ],
        ),
      ),
    );
  }
}
