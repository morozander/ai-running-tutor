import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/form_error_text.dart';
import '../../../core/widgets/submit_button.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'save_failure_listener.dart';

/// What the questions of a [StepForm] need from it.
class StepFields {
  const StepFields({
    required this.refused,
    required this.changed,
    required this.submit,
  });

  /// The server's refusal of one answer, until an answer changes.
  final FieldRefused? refused;

  /// To be called whenever an answer changes.
  final VoidCallback changed;
  final VoidCallback submit;

  /// The server's rule for the answer it names [serverField], if it refused it.
  String? ruleFor(String serverField) =>
      refused?.field == serverField ? refused!.message : null;
}

/// The frame of a step's questions. It judges them from the first submit on,
/// sends them, and says why a save failed.
class StepForm extends ConsumerStatefulWidget {
  const StepForm({
    required this.step,
    required this.submitLabel,
    required this.hasPlaceFor,
    required this.send,
    required this.questions,
    this.onSaved,
    super.key,
  });

  final OnboardingStep step;
  final String submitLabel;

  /// True when a question can show the server's refusal of this input field.
  final bool Function(String serverField) hasPlaceFor;

  /// Saves the answers, once they have passed their rules.
  final Future<bool> Function(OnboardingSaveController save) send;
  final List<Widget> Function(StepFields fields) questions;
  final VoidCallback? onSaved;

  @override
  ConsumerState<StepForm> createState() => _StepFormState();
}

class _StepFormState extends ConsumerState<StepForm> {
  final _form = GlobalKey<FormState>();

  /// The answers are only judged from the first submit on.
  var _submitted = false;

  late final _save = onboardingSaveProvider(widget.step);

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    final saved = await widget.send(ref.read(_save.notifier));
    if (saved && mounted) widget.onSaved?.call();
  }

  @override
  Widget build(BuildContext context) {
    listenForRefusedStep(context, ref, widget.step);
    final submission = ref.watch(_save);
    final busy = submission.isLoading;
    final error = busy ? null : submission.error;
    final refused = switch (error) {
      final FieldRefused refused when widget.hasPlaceFor(refused.field) =>
        refused,
      _ => null,
    };
    // A refused step is announced as the runner is moved on.
    final formFailed =
        error != null && error is! StepRefused && refused == null;
    return Form(
      key: _form,
      autovalidateMode: _submitted
          ? AutovalidateMode.always
          : AutovalidateMode.disabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...widget.questions(
            StepFields(
              refused: refused,
              changed: () => ref.read(_save.notifier).clearError(),
              submit: _submit,
            ),
          ),
          if (formFailed) ...[
            const SizedBox(height: 16),
            const FormErrorText(saveFailedMessage),
          ],
          const SizedBox(height: 24),
          SubmitButton(
            label: widget.submitLabel,
            busyLabel: 'Saving',
            busy: busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
