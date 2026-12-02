import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/common/document_upload_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/common/profile_details_step.dart';
import 'package:workbridge/features/complete_profile_details/presentation/widgets/job_seeker/skills_and_preferences_step.dart';
import 'package:workbridge/generated/l10n.dart';

class CompleteProfileDetails extends StatefulWidget {
  final UserPath role;

  const CompleteProfileDetails({super.key, required this.role});

  @override
  State<CompleteProfileDetails> createState() => _CompleteProfileDetailsState();
}

class _CompleteProfileDetailsState extends State<CompleteProfileDetails> {
  late final PageController _pageController;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int get _totalSteps => widget.role == UserPath.work ? 3 : 2;

  void _goToStep(int step) {
    if (step < 0 || step >= _totalSteps) return;
    FocusScope.of(context).unfocus();
    _pageController.animateToPage(step, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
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

    return PopScope(
      canPop: _currentStep == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _currentStep > 0) {
          _goToStep(_currentStep - 1);
        }
      },
      child: Scaffold(
        // Dark header background color
        backgroundColor: colors.inverseSurface,
        body: SafeArea(
          bottom: false, // Allows white container to stretch cleanly to the bottom edge
          child: Column(
            children: [
              // --- 1. Top Header Bar ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Ink(
                      decoration: ShapeDecoration(shape: const CircleBorder(), color: _currentStep != 0 ? colors.surfaceContainerLowest.withAlpha(90) : colors.surfaceContainerLowest.withAlpha(20)),
                      child: IconButton(onPressed: _currentStep == 0 ? null : () => _goToStep(_currentStep - 1), icon: const Icon(Icons.keyboard_arrow_left_rounded), disabledColor: Colors.white54, color: Colors.white, iconSize: 32),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      l10n.completeYourProfile,
                      style: textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // --- 2. Rounded White Container with PageView ---
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32), // Top rounded corners
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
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
                          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                          child: ProfileDetailsStep(onNext: _nextStep),
                        ),
                        if (widget.role == UserPath.work)
                          SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                            child: SkillsAndPreferences(onNext: _nextStep),
                          ),
                        SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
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
    );
  }
}
