import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';
import '../widgets/login_method_switcher.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onBack,
    required this.onSendOtp,
    required this.onSignIn,
    required this.onForgotPassword,
    required this.onRegister,
  });

  final VoidCallback onBack;
  final ValueChanged<String> onSendOtp;
  final void Function(String identifier, String password) onSignIn;
  final VoidCallback onForgotPassword;
  final VoidCallback onRegister;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  LoginMethod _selectedMethod = LoginMethod.mobileOtp;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _changeLoginMethod(LoginMethod method) {
    setState(() {
      _selectedMethod = method;
    });
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final identifier = _identifierController.text.trim();

    if (_selectedMethod == LoginMethod.mobileOtp) {
      widget.onSendOtp(identifier);
    } else {
      widget.onSignIn(identifier, _passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 512),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          LoginHeader(onBack: widget.onBack),

                          const SizedBox(height: AppSpacing.xl),

                          _buildLoginContent(),

                          const SizedBox(height: AppSpacing.xl),

                          _buildFooter(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoginContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Welcome back', style: AppTypography.headlineLarge),

        const SizedBox(height: AppSpacing.xs),

        Text(
          'Sign in with your registered mobile number or email '
          'to manage your porter bookings.',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        LoginMethodSwitcher(
          selectedMethod: _selectedMethod,
          onChanged: _changeLoginMethod,
        ),

        const SizedBox(height: AppSpacing.lg),

        LoginForm(
          method: _selectedMethod,
          identifierController: _identifierController,
          passwordController: _passwordController,
          formKey: _formKey,
          onSubmit: _handleSubmit,
          onForgotPassword: widget.onForgotPassword,
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'New to Coolie No. 1?',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: widget.onRegister,
          child: Text(
            'Register now',
            style: AppTypography.labelLarge.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
