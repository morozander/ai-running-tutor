import 'package:material_ui/material_ui.dart';

/// Placeholder until account confirmation lands on the phone.
class ConfirmSignUpScreen extends StatelessWidget {
  const ConfirmSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm your email')),
      body: const Center(child: Text('Confirmation is not available yet.')),
    );
  }
}
