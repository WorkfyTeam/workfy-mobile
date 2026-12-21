import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/generated/l10n.dart';

/// Decorative hero illustration component for Introduction / Welcome slides.
class IntroVectorIllustration extends StatelessWidget {
  final int slideIndex;

  const IntroVectorIllustration({
    super.key,
    required this.slideIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AspectRatio(
      aspectRatio: 1.1,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer ambient glowing background circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: isDark ? 0.25 : 0.18),
                    AppColors.primary.withValues(alpha: 0.0),
                  ],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),

            // Main central decorative container
            Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? AppColors.darkSurface
                    : AppColors.lightSurfaceContainer,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(
                      alpha: isDark ? 0.2 : 0.1,
                    ),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(
                  color: isDark
                      ? AppColors.darkBorder
                      : AppColors.primary.withValues(alpha: 0.15),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: _buildSlideContent(context, isDark),
              ),
            ),

            // Floating Badge 1 (Top Right)
            Positioned(
              top: 20,
              right: 24,
              child: _buildFloatingBadge(
                context,
                icon: _getTopBadgeIcon(slideIndex),
                label: _getTopBadgeLabel(context, slideIndex),
                isDark: isDark,
              ),
            ),

            // Floating Badge 2 (Bottom Left)
            Positioned(
              bottom: 24,
              left: 20,
              child: _buildFloatingBadge(
                context,
                icon: _getBottomBadgeIcon(slideIndex),
                label: _getBottomBadgeLabel(context, slideIndex),
                isDark: isDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlideContent(BuildContext context, bool isDark) {
    switch (slideIndex) {
      case 0:
        return Image.asset(
          isDark ? AppAssets.appIconWhiteDotNoBG : AppAssets.appIconDotNoBG,
          height: 125,
          width: 125,
          fit: BoxFit.contain,
        );

      case 1:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withValues(alpha: 0.12),
          ),
          child: const Icon(
            Icons.work_outline_rounded,
            size: 64,
            color: AppColors.primary,
          ),
        );

      case 2:
      default:
        return Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withValues(alpha: 0.12),
          ),
          child: const Icon(
            Icons.home_repair_service_outlined,
            size: 64,
            color: AppColors.primary,
          ),
        );
    }
  }

  Widget _buildFloatingBadge(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceHigh : AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: AppColors.primary,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getTopBadgeIcon(int index) {
    switch (index) {
      case 0:
        return Icons.hub_outlined;
      case 1:
        return Icons.search_rounded;
      case 2:
      default:
        return Icons.verified_outlined;
    }
  }

  String _getTopBadgeLabel(BuildContext context, int index) {
    final l10n = S.of(context);
    switch (index) {
      case 0:
        return l10n.badgeConnected;
      case 1:
        return l10n.badgeExploreJobs;
      case 2:
      default:
        return l10n.badgeVerifiedTechs;
    }
  }

  IconData _getBottomBadgeIcon(int index) {
    switch (index) {
      case 0:
        return Icons.shield_outlined;
      case 1:
        return Icons.bolt_rounded;
      case 2:
      default:
        return Icons.handyman_outlined;
    }
  }

  String _getBottomBadgeLabel(BuildContext context, int index) {
    final l10n = S.of(context);
    switch (index) {
      case 0:
        return l10n.badgeSecure;
      case 1:
        return l10n.badgeFastGigs;
      case 2:
      default:
        return l10n.badgeQualityRepair;
    }
  }
}
