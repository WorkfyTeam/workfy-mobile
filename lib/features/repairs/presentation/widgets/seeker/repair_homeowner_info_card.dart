import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/rating_badge.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairHomeownerInfoCard extends StatelessWidget {
  final RepairRequestEntity repair;
  final VoidCallback? onTap;

  const RepairHomeownerInfoCard({super.key, required this.repair, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest.withAlpha(100),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.outlineVariant.withAlpha(100)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: colors.primaryContainer,
              child: Icon(
                Icons.person_outline_rounded,
                color: colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    repair.homeownerFirstName ?? l10n.user,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  RatingBadge(
                    averageScore: repair.homeownerAverageScore,
                    totalReviews: repair.homeownerReviewCount,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 20, color: colors.outline),
          ],
        ),
      ),
    );
  }
}
