import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';

/// Animated page indicator for Introduction slides.
class IntroPageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const IntroPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          height: 8.0,
          width: isActive ? 28.0 : 8.0,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary
                : (isDark
                      ? AppColors.darkBorder
                      : AppColors.primary.withValues(alpha: 0.2)),
            borderRadius: BorderRadius.circular(4.0),
          ),
        );
      }),
    );
  }
}
