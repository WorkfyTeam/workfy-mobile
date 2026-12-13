import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/widgets/application_status_badge.dart';

class ApplicantProfileHeaderCard extends StatelessWidget {
  final ApplicationEntity application;

  const ApplicantProfileHeaderCard({super.key, required this.application});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: colors.primaryContainer,
                        child: Text(
                          application.applicantFirstName?.isNotEmpty == true
                              ? application.applicantFirstName![0].toUpperCase()
                              : 'A',
                          style: textTheme.titleLarge?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    application.applicantFullName,
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (application.applicantIsVerified) ...[
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.verified_rounded,
                                    color: Colors.blue,
                                    size: 18,
                                  ),
                                ],
                              ],
                            ),
                            if (application.applicantEmail != null)
                              Text(
                                application.applicantEmail!,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.outline,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ApplicationStatusBadge(status: application.status),
              ],
            ),
            if (application.applicantLocation != null &&
                application.applicantLocation!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    application.applicantLocation!,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.outline,
                    ),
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
