import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/common/document_upload_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/common/profile_details_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/job_seeker/skills_and_preferences_step.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

// TODO: Manage fields for each profile type
class CompleteProfileDetails extends StatelessWidget {
  final UserPath role;
  final int initialStep;

  const CompleteProfileDetails({
    super.key,
    required this.role,
    this.initialStep = 0,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CompleteProfileBloc>(
      create: (_) =>
          sl<CompleteProfileBloc>()..add(const FetchSkillsRequested()),
      child: _CompleteProfileView(role: role, initialStep: initialStep),
    );
  }
}

class _CompleteProfileView extends StatefulWidget {
  final UserPath role;
  final int initialStep;

  const _CompleteProfileView({required this.role, required this.initialStep});

  @override
  State<_CompleteProfileView> createState() => _CompleteProfileViewState();
}

class _CompleteProfileViewState extends State<_CompleteProfileView> {
  late final PageController _pageController;
  late int _currentStep;

  @override
  void initState() {
    super.initState();
    final clampedStep = widget.initialStep.clamp(0, _totalSteps - 1);
    _currentStep = clampedStep;
    _pageController = PageController(initialPage: clampedStep);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int get _totalSteps => widget.role == UserPath.businessOwner ? 3 : 2;

  void _goToStep(int step) {
    if (step < 0 || step >= _totalSteps) return;
    FocusScope.of(context).unfocus();
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      _goToStep(_currentStep + 1);
    } else {
      _handleFinish();
    }
  }

  void _handleFinish() {
    FocusScope.of(context).unfocus();
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return BlocListener<CompleteProfileBloc, CompleteProfileState>(
      listener: (context, state) {
        if (state is CompleteProfileFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.failure.message)));
        }
      },
      child: PopScope(
        canPop: _currentStep == 0,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop && _currentStep > 0) {
            _goToStep(_currentStep - 1);
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).brightness == Brightness.light
              ? colors.inverseSurface
              : colors.surfaceContainerLowest,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  child: Row(
                    children: [
                      Ink(
                        decoration: ShapeDecoration(
                          shape: const CircleBorder(),
                          color: _currentStep != 0
                              ? colors.surfaceContainerLowest.withAlpha(90)
                              : colors.surfaceContainerLowest.withAlpha(20),
                        ),
                        child: IconButton(
                          onPressed: _currentStep == 0
                              ? null
                              : () => _goToStep(_currentStep - 1),
                          icon: const Icon(Icons.keyboard_arrow_left_rounded),
                          disabledColor: Colors.white54,
                          color: Colors.white,
                          iconSize: 32,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        l10n.completeYourProfile,
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colors.surfaceContainer,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        onPageChanged: (index) {
                          setState(() {
                            _currentStep = index;
                          });
                        },
                        children: [
                          SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 28.0,
                            ),
                            child: ProfileDetailsStep(
                              role: widget.role,
                              onNext: _nextStep,
                            ),
                          ),
                          if (widget.role == UserPath.businessOwner)
                            SingleChildScrollView(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 28.0,
                              ),
                              child: SkillsAndPreferences(onNext: _nextStep),
                            ),
                          SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24.0,
                              vertical: 28.0,
                            ),
                            child: DocumentUpload(onSave: _handleFinish),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
