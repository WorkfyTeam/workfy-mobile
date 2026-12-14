import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerRepairCard extends StatelessWidget {
  final RepairRequestEntity repair;
  final VoidCallback? onTap;

  const SeekerRepairCard({
    super.key,
    required this.repair,
    this.onTap,
  });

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
        border: Border.all(color: colors.outlineVariant.withAlpha(120)),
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
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer.withAlpha(120),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.home_repair_service_rounded,
                        color: colors.secondary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            repair.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (repair.homeownerFirstName != null &&
                              repair.homeownerFirstName!.isNotEmpty)
                            Row(
                              children: [
                                Text(
                                  "${l10n.postedBy}: ${repair.homeownerFirstName}",
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.outline,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                if (repair.homeownerAverageScore != null) ...[
                                  Icon(
                                    Icons.star_rounded,
                                    size: 16,
                                    color: Colors.amber.shade700,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    repair.homeownerAverageScore!
                                        .toStringAsFixed(1),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (repair.homeownerReviewCount > 0)
                                    Text(
                                      " (${repair.homeownerReviewCount})",
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: colors.outline,
                                          ),
                                    ),
                                ] else ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.tagBackground,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      l10n.newLabel,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: palette.tagForeground,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                        ],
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
                  crossAxisAlignment: WrapCrossAlignment.center,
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: palette.tagBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          repair.skillName!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: palette.tagForeground,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      budgetText,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      repair.applicationsCount > 0
                          ? l10n.currentlyAppliedCount(repair.applicationsCount)
                          : l10n.noAppliesYet,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.outline,
                      ),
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
