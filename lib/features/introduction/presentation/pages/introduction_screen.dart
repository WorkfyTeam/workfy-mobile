import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/localization/locale_cubit.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/introduction/presentation/widgets/intro_page_indicator.dart';
import 'package:workbridge/features/introduction/presentation/widgets/intro_page_item.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

/// Welcome / Introduction screen presented on the first app launch only.
class IntroductionScreen extends StatefulWidget {
  const IntroductionScreen({super.key});

  @override
  State<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends State<IntroductionScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isNavigating = false;

  static const int _slideCount = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onFinishIntroduction() async {
    if (_isNavigating) return;
    setState(() => _isNavigating = true);

    try {
      final storage = sl<SecureStorageService>();
      await storage.setFirstLaunchCompleted();
    } catch (_) {
      // Non-blocking fallback
    }

    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  void _onNextPressed() {
    if (_currentPage < _slideCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _onFinishIntroduction();
    }
  }

  void _toggleLanguage(BuildContext context) {
    final localeCubit = context.read<LocaleCubit>();
    final currentLanguage = localeCubit.state.languageCode;
    final nextLanguage = currentLanguage == 'ar' ? 'en' : 'ar';
    localeCubit.changeLanguage(nextLanguage);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLastPage = _currentPage == _slideCount - 1;

    final slidesData = [
      (
        title: l10n.introSlide1Title,
        subtitle: l10n.introSlide1Subtitle,
      ),
      (
        title: l10n.introSlide2Title,
        subtitle: l10n.introSlide2Subtitle,
      ),
      (
        title: l10n.introSlide3Title,
        subtitle: l10n.introSlide3Subtitle,
      ),
    ];

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Language Selector & Skip Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Language Toggle Switcher (matching AppPreferencesCard Cubit pattern)
                  BlocBuilder<LocaleCubit, Locale>(
                    builder: (context, locale) {
                      final isArabic = locale.languageCode == 'ar';
                      return TextButton.icon(
                        onPressed: () => _toggleLanguage(context),
                        icon: const Icon(
                          Icons.language_rounded,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        label: Text(
                          isArabic ? 'English' : 'العربية',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      );
                    },
                  ),

                  // Skip Action Button
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: isLastPage ? 0.0 : 1.0,
                    child: TextButton(
                      onPressed: isLastPage ? null : _onFinishIntroduction,
                      child: Text(
                        l10n.introSkip,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.darkTextMuted
                              : AppColors.lightTextMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Main PageView showing slides
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slideCount,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final data = slidesData[index];
                  return IntroPageItem(
                    slideIndex: index,
                    title: data.title,
                    subtitle: data.subtitle,
                  );
                },
              ),
            ),

            // Bottom Navigation Bar: Indicator & Primary Action Button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page Indicator
                  IntroPageIndicator(
                    count: _slideCount,
                    currentIndex: _currentPage,
                  ),

                  const SizedBox(height: 28),

                  // Main CTA Button (Next / Get Started)
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: AppButton.primary(
                      text: isLastPage ? l10n.introGetStarted : l10n.introNext,
                      isLoading: _isNavigating,
                      onPressed: _onNextPressed,
                      trailingIcon: isLastPage
                          ? const Icon(
                              Icons.check_rounded,
                              color: AppColors.white,
                              size: 20,
                            )
                          : const Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.white,
                              size: 20,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
