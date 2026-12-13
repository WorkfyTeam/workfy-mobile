import 'package:material_ui/material_ui.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/widgets/application_status_badge.dart';

class SeekerApplicationCard extends StatelessWidget {
  final ApplicationEntity application;
  final VoidCallback onTap;

  const SeekerApplicationCard({
    super.key,
    required this.application,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final formattedDate =
        '${application.appliedAt.day}/${application.appliedAt.month}/${application.appliedAt.year}';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colors.outlineVariant.withAlpha(120)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      application.jobTitle ?? l10n.jobPosition,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ApplicationStatusBadge(status: application.status),
                ],
              ),
              if (application.businessName != null &&
                  application.businessName!.isNotEmpty) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.business_rounded,
                      size: 16,
                      color: colors.outline,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      application.businessName!,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Wrap(
                children: [
                  if (application.jobLocation != null &&
                      application.jobLocation!.isNotEmpty) ...[
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: colors.outline,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      application.jobLocation!,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.outline,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  if (application.salaryText(l10n).isNotEmpty)
                    Row(
                      children: [
                        Icon(
                          Icons.payments_outlined,
                          size: 16,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          application.salaryText(l10n),
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Applied on $formattedDate',
                    style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  ),
                  Row(
                    children: [
                      Text(
                        'Details',
                        style: textTheme.labelMedium?.copyWith(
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
    );
  }
}
