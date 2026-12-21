import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/password_strength_bar.dart';
import 'package:workbridge/generated/l10n.dart';

class CredentialsStep extends StatefulWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;
  final bool isLoading;

  const CredentialsStep({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<CredentialsStep> createState() => _CredentialsStepState();
}

class _CredentialsStepState extends State<CredentialsStep> {
  final _stepFormKey = GlobalKey<FormState>();

  String? _validateName(String? value, S l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.errorFieldIsEmpty;
    }
    final trimmed = value.trim();
    if (trimmed.length < 2) {
      return l10n.errorNameField;
    }
    // Allows Arabic letters, English letters, spaces, hyphens, and apostrophes
    final nameRegex = RegExp(r"^[\u0621-\u064Aa-zA-Z\s\-']+$");

    if (!nameRegex.hasMatch(trimmed)) {
      return l10n.errorNameField;
    }
    return null;
  }

  String? _validatePhoneOrEmail(String? value, S l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.errorFieldIsEmpty;
    }
    final trimmed = value.trim();
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    final phoneRegex = RegExp(r'^(01[0125]\d{8}|\+?201[0125]\d{8})$');

    if (!emailRegex.hasMatch(trimmed) && !phoneRegex.hasMatch(trimmed)) {
      return l10n.errorEmailField;
    }
    return null;
  }

  String? _validatePassword(String? value, S l10n) {
    if (value == null || value.isEmpty) {
      return l10n.errorFieldIsEmpty;
    }
    if (value.length < 8) {
      return l10n.errorConfirmPasswordField;
    }
    return null;
  }

  void _handleSubmit() {
    FocusScope.of(context).unfocus();
    if (_stepFormKey.currentState!.validate()) {
      widget.onSubmit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final l10n = S.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - 48,
            ),
            child: Form(
              key: _stepFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    l10n.signupTitle1,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.signupSubtitle1,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Name Row
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: widget.firstNameController,
                          label: l10n.firstName,
                          hint: l10n.yourFirstName,
                          isRequired: true,
                          enabled: !widget.isLoading,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          validator: (value) => _validateName(value, l10n),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: widget.lastNameController,
                          label: l10n.lastName,
                          hint: l10n.yourLastName,
                          isRequired: true,
                          enabled: !widget.isLoading,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          validator: (value) => _validateName(value, l10n),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Email
                  AppTextField(
                    controller: widget.emailController,
                    label: l10n.email,
                    hint: l10n.yourEmail,
                    isRequired: true,
                    enabled: !widget.isLoading,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (value) => _validatePhoneOrEmail(value, l10n),
                    prefixIcon: Icon(
                      Icons.mail_outline_rounded,
                      color: colors.outline,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Password
                  AppTextField(
                    controller: widget.passwordController,
                    label: l10n.passwordField,
                    hint: l10n.createSecurePassword,
                    isPassword: true,
                    isRequired: true,
                    enabled: !widget.isLoading,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _handleSubmit(),
                    validator: (value) => _validatePassword(value, l10n),
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: colors.outline,
                    ),
                  ),
                  const SizedBox(height: 20),
                  PasswordStrengthBar(controller: widget.passwordController),

                  // Signup Button
                  const SizedBox(height: 32),
                  AppButton.primary(
                    text: l10n.signup,
                    trailingIcon: const Icon(Icons.arrow_forward_rounded),
                    isLoading: widget.isLoading,
                    onPressed: _handleSubmit,
                    height: 50,
                  ),

                  // Login Link
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.haveLoginAccount, style: textTheme.bodyMedium),
                      const SizedBox(width: 4),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () => context.pop(),
                        child: Text(
                          l10n.login,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
