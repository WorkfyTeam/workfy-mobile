import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_application_status_badge.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairApplicantCard extends StatelessWidget {
  final RepairApplicationEntity applicant;
  final VoidCallback? onTap;

  const RepairApplicantCard({
    super.key,
    required this.applicant,
    this.onTap,
  });

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${months[date.month - 1]}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final worker = applicant.worker;
    final fullName = worker != null ? worker.fullName : l10n.user;
    final location = worker?.location;
    final skills = worker?.skills ?? [];
    final averageScore = worker?.averageScore;
    final reviewCount = worker?.reviewCount ?? 0;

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
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        Icons.person_outline_rounded,
                        color: colors.onPrimaryContainer,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  fullName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              RepairApplicationStatusBadge(
                                status: applicant.status,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              if (averageScore != null) ...[
                                Icon(
                                  Icons.star_rounded,
                                  size: 16,
                                  color: Colors.amber.shade700,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  averageScore.toStringAsFixed(1),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (reviewCount > 0)
                                  Text(
                                    ' ($reviewCount)',
                                    style: theme.textTheme.bodySmall?.copyWith(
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
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: palette.tagForeground,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                              if (location != null && location.isNotEmpty) ...[
                                const SizedBox(width: 10),
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: colors.outline,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  location,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.outline,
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
                if (skills.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: skills.take(3).map((skill) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: palette.tagBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          skill.name,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: palette.tagForeground,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: 10),
                Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${l10n.posted}: ${_formatDate(applicant.appliedAt)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.outline,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          l10n.applicantProfile,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                      ],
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
