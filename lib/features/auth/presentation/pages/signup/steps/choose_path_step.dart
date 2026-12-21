import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/widgets/path_option_card.dart';
import 'package:workbridge/generated/l10n.dart';

enum UserPath { businessOwner, jobSeeker, homeService }

class ChoosePathStep extends StatelessWidget {
  final UserPath? selectedPath;
  final ValueChanged<UserPath> onPathSelected;
  final VoidCallback onNext;

  const ChoosePathStep({
    super.key,
    this.selectedPath,
    required this.onPathSelected,
    required this.onNext,
  });

  void _handleSelect(UserPath path) {
    onPathSelected(path);
    onNext();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  Theme.of(context).brightness == Brightness.light
                      ? AppAssets.appIconTextNoBG
                      : AppAssets.appIconWhiteTextNoBG,
                  height: 160,
                  width: 160,
                  fit: BoxFit.contain,
                  semanticLabel: l10n.appName,
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.signupTitle2,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.signupSubtitle2,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),

                // First Choice - Work
                PathOptionCard(
                  icon: Icons.person_outline_rounded,
                  title: l10n.workPathTitle,
                  subtitle: l10n.workPathSubtitle,
                  isSelected: selectedPath == UserPath.businessOwner,
                  backgroundColor: isDark ? null : const Color(0xFFE4F0EC),
                  onTap: () => _handleSelect(UserPath.businessOwner),
                ),
                const SizedBox(height: 18),

                // Second Choice - Hire
                PathOptionCard(
                  icon: Icons.apartment_rounded,
                  title: l10n.hirePathTitle,
                  subtitle: l10n.hirePathSubtitle,
                  isSelected: selectedPath == UserPath.jobSeeker,
                  backgroundColor: isDark ? null : const Color(0xFFF6E8E2),
                  onTap: () => _handleSelect(UserPath.jobSeeker),
                ),
                const SizedBox(height: 18),

                // Third Choice - Home Service
                PathOptionCard(
                  icon: Icons.home_filled,
                  title: l10n.homeServicePathTitle,
                  subtitle: l10n.homeServicePathSubtitle,
                  isSelected: selectedPath == UserPath.homeService,
                  backgroundColor: isDark ? null : const Color(0xFFF7EFE2),
                  onTap: () => _handleSelect(UserPath.homeService),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
