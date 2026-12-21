import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/repair_status_badge.dart';

class RepairRequestCard extends StatelessWidget {
  final RepairRequestEntity repair;
  final VoidCallback? onTap;
  const RepairRequestCard({super.key, required this.repair, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      repair.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  RepairStatusBadge(status: repair.status),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (repair.skillName != null)
                    Chip(label: Text(repair.skillName!)),
                  Text(
                    'EGP ${repair.budgetMin.toStringAsFixed(0)} - ${repair.budgetMax.toStringAsFixed(0)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(repair.location, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 18,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(width: 4),
                  Text('${repair.applicationsCount} applications'),
                  if (repair.contactPhone != null) ...[
                    const Spacer(),
                    const Icon(Icons.phone_outlined, size: 17),
                    const SizedBox(width: 4),
                    Text(repair.contactPhone!),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
