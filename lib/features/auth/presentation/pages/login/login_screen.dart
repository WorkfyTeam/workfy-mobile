import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
      create: (_) => sl<AuthBloc>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _rememberValue = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    context.read<AuthBloc>().add(
      AuthLoginRequested(
        email: email,
        password: password,
        rememberMe: _rememberValue,
      ),
    );
  }

  String? _validateEmail(String? value, S l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.errorFieldIsEmpty;
    }
    final trimmed = value.trim();
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(trimmed)) {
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

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final l10n = S.of(context);

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          if (state.user.isProfileComplete) {
            context.go(AppRoutes.home);
          } else {
            final userPath = (state.user.role == 'business_owner')
                ? UserPath.hire
                : UserPath.work;
            context.go(AppRoutes.completeProfileDetails, extra: userPath);
          }
        } else if (state is AuthFailure) {
          showFailureBottomSheet(context, state.failure);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 100.0,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo
                    Image.asset(
                      AppAssets.appIconTextNoBG,
                      height: 172,
                      width: 172,
                      fit: BoxFit.contain,
                      semanticLabel: l10n.appName,
                    ),

                    // Form Fields
                    const SizedBox(height: 60),
                    AppTextField(
                      controller: _emailController,
                      label: l10n.email,
                      hint: l10n.yourEmail,
                      isRequired: true,
                      enabled: !isLoading,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) => _validateEmail(value, l10n),
                      prefixIcon: Icon(
                        Icons.mail_outline_rounded,
                        color: colors.outline,
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _passwordController,
                      label: l10n.passwordField,
                      hint: l10n.passwordField,
                      isPassword: true,
                      isRequired: true,
                      enabled: !isLoading,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) =>
                          isLoading ? null : _handleLogin(),
                      validator: (value) => _validatePassword(value, l10n),
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        color: colors.outline,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Checkbox(
                              value: _rememberValue,
                              activeColor: colors.primary,
                              onChanged: isLoading
                                  ? null
                                  : (value) => setState(
                                      () => _rememberValue = value ?? false,
                                    ),
                            ),
                            Text(
                              l10n.rememberCheckbox,
                              style: textTheme.labelMedium,
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: isLoading ? null : () {},
                          child: Text(l10n.forgotPassword),
                        ),
                      ],
                    ),

                    // Login Button
                    const SizedBox(height: 32),
                    AppButton.primary(
                      text: l10n.login,
                      trailingIcon: const Icon(Icons.arrow_forward_rounded),
                      isLoading: isLoading,
                      onPressed: isLoading ? null : _handleLogin,
                      height: 50,
                    ),

                    // Sign Up
                    const SizedBox(height: 40),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.haveNoLoginAccount,
                                style: textTheme.bodyMedium,
                              ),
                              const SizedBox(width: 4),
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: isLoading
                                    ? null
                                    : () => context.push(AppRoutes.signup),
                                child: Text(
                                  l10n.signup,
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
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
