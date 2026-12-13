import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairDetailsBottomSheet extends StatelessWidget {
  final RepairRequestEntity repair;

  const RepairDetailsBottomSheet({super.key, required this.repair});

  static void show(BuildContext context, RepairRequestEntity repair) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => RepairDetailsBottomSheet(repair: repair),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final budgetText = repair.budgetMin == repair.budgetMax
        ? '${repair.budgetMin.toStringAsFixed(0)} EGP'
        : '${repair.budgetMin.toStringAsFixed(0)} - ${repair.budgetMax.toStringAsFixed(0)} EGP';

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: 20,
        end: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer.withAlpha(120),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.home_repair_service_rounded,
                  color: colors.secondary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      repair.title,
                      style: theme.textTheme.titleLarge?.copyWith(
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
                              repair.homeownerAverageScore!.toStringAsFixed(1),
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
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Text(repair.location, style: theme.textTheme.bodyMedium),
              if (repair.skillName != null && repair.skillName!.isNotEmpty) ...[
                const SizedBox(width: 16),
                Icon(Icons.build_outlined, size: 18, color: colors.primary),
                const SizedBox(width: 8),
                Text(repair.skillName!, style: theme.textTheme.bodyMedium),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.payments_outlined, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Text(
                budgetText,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (repair.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              l10n.jobDescription,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(repair.description, style: theme.textTheme.bodyMedium),
          ],
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                context.read<RepairsBloc>().add(ApplyToRepairEvent(repair.id));
              },
              icon: const Icon(Icons.send_rounded),
              label: Text(l10n.applyForRepair),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
