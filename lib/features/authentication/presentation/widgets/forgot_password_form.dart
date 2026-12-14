import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key, required this.onSubmit});

  final ValueChanged<String> onSubmit;

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();

  String? _validateIdentifier(String? value) {
    final identifier = value?.trim() ?? '';

    if (identifier.isEmpty) {
      return 'Please enter your mobile number or email.';
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    final mobile = identifier.replaceAll(RegExp(r'[\s-]'), '');

    final mobileRegex = RegExp(r'^(\+91)?[6-9]\d{9}$');

    if (!emailRegex.hasMatch(identifier) && !mobileRegex.hasMatch(mobile)) {
      return 'Enter a valid mobile number or email.';
    }

    return null;
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onSubmit(_identifierController.text.trim());
  }

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outline),
        boxShadow: [
          BoxShadow(
            color: AppColors.onBackground.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              controller: _identifierController,
              label: 'Mobile number or email',
              hint: 'Enter mobile number or email',
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              validator: _validateIdentifier,
              onSubmitted: (_) => _handleSubmit(),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Send Reset Code',
              onPressed: _handleSubmit,
              variant: AppButtonVariant.primary,
            ),
          ],
        ),
      ),
    );
  }
}
