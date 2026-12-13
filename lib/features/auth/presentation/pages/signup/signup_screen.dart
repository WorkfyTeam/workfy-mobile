import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/email_password_step.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/name_step.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/widgets/signup_step_counter.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
      create: (_) => sl<AuthBloc>(),
      child: const _SignupView(),
    );
  }
}

class _SignupView extends StatefulWidget {
  const _SignupView();

  @override
  State<_SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<_SignupView> {
  final _pageController = PageController();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  int _currentStep = 0;
  UserPath? _selectedPath;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goToStep(int step) {
    if (step < 0 || step > 2) return;
    FocusScope.of(context).unfocus();
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (_selectedPath != null) {
        _goToStep(1);
      }
    } else if (_currentStep == 1) {
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      if (email.isNotEmpty && password.isNotEmpty) {
        FocusScope.of(context).unfocus();

        context.read<AuthBloc>().add(IsEmailExist(email: email));
      }
    } else if (_currentStep == 2) {
      _handleSignup();
    }
  }

  void _handleSignup() {
    FocusScope.of(context).unfocus();

    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _goToStep(1);
      return;
    }

    if (firstName.isEmpty || lastName.isEmpty) {
      _goToStep(2);
      return;
    }

    final role = _getRole(_selectedPath!);
    context.read<AuthBloc>().add(
      AuthRegisterRequested(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        role: role,
      ),
    );
  }

  Role _getRole(UserPath userPath) {
    switch (userPath) {
      case UserPath.businessOwner:
        return Role.jobSeeker;
      case UserPath.jobSeeker:
        return Role.businessOwner;
      case UserPath.homeService:
        return Role.homeowner;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = S.of(context);

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.go(AppRoutes.completeProfileDetails, extra: _selectedPath);
        } else if (state is EmailChecked) {
          if (!state.emailExist) {
            _goToStep(2);
          }
        } else if (state is AuthFailure) {
          showFailureBottomSheet(context, state.failure);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return PopScope(
          canPop: _currentStep == 0 && !isLoading,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop && !isLoading && _currentStep > 0) {
              _goToStep(_currentStep - 1);
            }
          },
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 20.0,
                  end: 20.0,
                  top: 20.0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SignupStepCounter(step: _currentStep),
                    const SizedBox(height: 28),
                    Image.asset(
                      AppAssets.appIconTextNoBG,
                      height: 120,
                      width: 120,
                      fit: BoxFit.contain,
                      semanticLabel: l10n.appName,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: PageView(
                        scrollDirection: Axis.horizontal,
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (index) {
                          setState(() {
                            _currentStep = index;
                          });
                        },
                        children: [
                          ChoosePathStep(
                            selectedPath: _selectedPath,
                            onPathSelected: (path) {
                              setState(() {
                                _selectedPath = path;
                              });
                            },
                            onNext: _nextStep,
                          ),
                          EmailPasswordStep(
                            emailController: _emailController,
                            passwordController: _passwordController,
                            onNext: _nextStep,
                            isLoading: isLoading,
                          ),
                          NameStep(
                            firstNameController: _firstNameController,
                            lastNameController: _lastNameController,
                            onSubmit: _handleSignup,
                            isLoading: isLoading,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            "${l10n.signupScreenFooterTerms} ",
                            style: textTheme.bodySmall,
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              l10n.termsOfService,
                              style: textTheme.bodySmall?.copyWith(
                                decoration: TextDecoration.underline,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(" & ", style: textTheme.bodySmall),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              l10n.privacyPolicy,
                              style: textTheme.bodySmall?.copyWith(
                                decoration: TextDecoration.underline,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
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
