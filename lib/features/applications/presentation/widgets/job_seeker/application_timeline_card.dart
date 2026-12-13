import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class ApplicationTimelineCard extends StatelessWidget {
  final ApplicationEntity application;
  final String appliedDateFormatted;
  final String? decidedDateFormatted;

  const ApplicationTimelineCard({
    super.key,
    required this.application,
    required this.appliedDateFormatted,
    this.decidedDateFormatted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.green,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.statusApplied,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Submitted on $appliedDateFormatted',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.outline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (decidedDateFormatted != null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(
                    application.status == ApplicationStatus.accepted
                        ? Icons.task_alt_rounded
                        : (application.status == ApplicationStatus.rejected
                              ? Icons.cancel_outlined
                              : Icons.info_outline_rounded),
                    color: application.status == ApplicationStatus.accepted
                        ? Colors.green
                        : (application.status == ApplicationStatus.rejected
                              ? Colors.red
                              : colors.outline),
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Decision: ${application.status.label(l10n)}',
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Updated on $decidedDateFormatted',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.outline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
