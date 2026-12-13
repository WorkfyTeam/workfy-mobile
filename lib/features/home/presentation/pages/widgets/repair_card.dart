import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairCard extends StatelessWidget {
  final RepairRequestEntity repair;
  final VoidCallback? onTap;

  const RepairCard({super.key, required this.repair, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final budgetText = repair.budgetMin == repair.budgetMax
        ? '${repair.budgetMin.toStringAsFixed(0)} EGP'
        : '${repair.budgetMin.toStringAsFixed(0)} - ${repair.budgetMax.toStringAsFixed(0)} EGP';

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer.withAlpha(120),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.home_repair_service_rounded,
                        color: colors.secondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            repair.title,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          if (repair.homeownerFirstName != null &&
                              repair.homeownerFirstName!.isNotEmpty)
                            Row(
                              children: [
                                Text(
                                  "${l10n.postedBy}: ${repair.homeownerFirstName}",
                                  style: theme.textTheme.bodyMedium,
                                ),
                                if (repair.homeownerAverageScore != null) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.star_rounded,
                                    size: 16,
                                    color: Colors.amber.shade700,
                                  ),
                                  Text(
                                    repair.homeownerAverageScore!
                                        .toStringAsFixed(1),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.matchBackground,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        repair.status.name.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: palette.matchForeground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                if (repair.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    repair.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 3,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: colors.outline,
                        ),
                        const SizedBox(width: 2),
                        Text(repair.location, style: theme.textTheme.bodySmall),
                      ],
                    ),
                    if (repair.skillName != null &&
                        repair.skillName!.isNotEmpty) ...[
                      Text("●", style: theme.textTheme.bodySmall),
                      Text(repair.skillName!, style: theme.textTheme.bodySmall),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      budgetText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      repair.applicationsCount > 0
                          ? l10n.currentlyAppliedCount(repair.applicationsCount)
                          : l10n.noAppliesYet,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RepairCardSkeleton extends StatelessWidget {
  const RepairCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant, width: 1.0),
      ),
      child: Shimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(width: 48, height: 48, borderRadius: 12),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShimmerBox(width: 150, height: 16, borderRadius: 4),
                      SizedBox(height: 8),
                      ShimmerBox(width: 95, height: 12, borderRadius: 4),
                    ],
                  ),
                ),
                ShimmerBox(width: 60, height: 22, borderRadius: 999),
              ],
            ),
            const SizedBox(height: 12),
            const ShimmerBox(
              width: double.infinity,
              height: 12,
              borderRadius: 4,
            ),
            const SizedBox(height: 6),
            const ShimmerBox(width: 180, height: 12, borderRadius: 4),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ShimmerBox(width: 100, height: 14, borderRadius: 4),
                ShimmerBox(width: 80, height: 12, borderRadius: 4),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
