import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repair_application_status_badge.dart';

class RepairApplicantHeaderCard extends StatelessWidget {
  final String fullName;
  final String? location;
  final RepairApplicationStatus status;

  const RepairApplicantHeaderCard({
    super.key,
    required this.fullName,
    this.location,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withAlpha(100),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.person_outline_rounded,
              size: 32,
              color: colors.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        fullName,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    RepairApplicationStatusBadge(status: status),
                  ],
                ),
                const SizedBox(height: 4),
                if (location != null && location!.isNotEmpty)
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: colors.outline,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        location!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.outline,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
