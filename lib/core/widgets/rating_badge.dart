import 'package:material_ui/material_ui.dart';
import 'package:workbridge/generated/l10n.dart';

/// Displays a compact star rating summary (e.g., `★ 4.8 (12 reviews)` or `New`).
class RatingBadge extends StatelessWidget {
  final double? averageScore;
  final int? totalReviews;
  final double iconSize;
  final bool showReviewsCount;

  const RatingBadge({
    super.key,
    this.averageScore,
    this.totalReviews,
    this.iconSize = 16,
    this.showReviewsCount = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = S.of(context);

    final hasScore = averageScore != null && averageScore! > 0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.star_rounded,
          size: iconSize,
          color: hasScore ? Colors.amber.shade600 : colors.outline,
        ),
        const SizedBox(width: 4),
        Text(
          hasScore ? averageScore!.toStringAsFixed(1) : l10n.newLabel,
          style: textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: hasScore ? colors.onSurface : colors.onSurfaceVariant,
          ),
        ),
        if (showReviewsCount && totalReviews != null && totalReviews! > 0) ...[
          const SizedBox(width: 4),
          Text(
            l10n.reviewsCount(totalReviews!),
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
