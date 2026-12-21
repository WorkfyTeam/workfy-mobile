import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/features/introduction/presentation/widgets/intro_vector_illustration.dart';

/// Represents an individual slide layout in the Introduction / Welcome flow.
class IntroPageItem extends StatelessWidget {
  final int slideIndex;
  final String title;
  final String subtitle;

  const IntroPageItem({
    super.key,
    required this.slideIndex,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 1),

          // Central Hero Illustration
          IntroVectorIllustration(slideIndex: slideIndex),

          const SizedBox(height: 36),

          // Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              height: 1.25,
            ),
          ),

          const SizedBox(height: 16),

          // Subtitle / Description
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              height: 1.5,
              fontSize: 15,
            ),
          ),

          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
