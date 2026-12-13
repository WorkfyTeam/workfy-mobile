import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/status_badge.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class OwnerJobCard extends StatelessWidget {
  final JobEntity job;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const OwnerJobCard({
    super.key,
    required this.job,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final (
      Color statusBg,
      Color statusColor,
      String statusLabel,
    ) = switch (job.status) {
      JobStatus.open => (
        Colors.green.withAlpha(30),
        Colors.green.shade700,
        l10n.jobStatusOpen,
      ),
      JobStatus.filled => (
        Colors.blue.withAlpha(30),
        Colors.blue.shade700,
        l10n.jobStatusFilled,
      ),
      JobStatus.closed => (
        colors.surfaceContainerHighest,
        colors.outline,
        l10n.jobStatusClosed,
      ),
    };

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
                      job.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StatusBadge(
                        label: statusLabel,
                        foregroundColor: statusColor,
                        backgroundColor: statusBg,
                        fontSize: 11,
                        borderRadius: 8,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                      ),
                      IconButton(
                        onPressed: onDelete,
                        tooltip: l10n.deleteJobTooltip,
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    job.location,
                    style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.work_outline_rounded,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    job.jobType.label(l10n),
                    style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer.withAlpha(120),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.people_alt_outlined,
                          size: 16,
                          color: colors.onPrimaryContainer,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${job.applicationsCount} Applicants',
                          style: textTheme.labelMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        l10n.viewApplicantsLabel,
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
