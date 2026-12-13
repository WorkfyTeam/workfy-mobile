import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairKeyInfoGrid extends StatelessWidget {
  final RepairRequestEntity repair;
  final String budgetText;

  const RepairKeyInfoGrid({
    super.key,
    required this.repair,
    required this.budgetText,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _InfoCard(
                icon: Icons.location_on_outlined,
                label: l10n.locationLabel,
                value: repair.location,
                colors: colors,
                textTheme: theme.textTheme,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _InfoCard(
                icon: Icons.payments_outlined,
                label: l10n.compensationAndPositionsSection,
                value: budgetText,
                valueColor: colors.primary,
                colors: colors,
                textTheme: theme.textTheme,
              ),
            ),
          ],
        ),
        if (repair.skillName != null && repair.skillName!.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.outlineVariant.withAlpha(100)),
            ),
            child: Row(
              children: [
                Icon(Icons.build_outlined, size: 18, color: colors.primary),
                const SizedBox(width: 8),
                Text(
                  '${l10n.mainSkill}: ${repair.skillName}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  final ColorScheme colors;
  final TextTheme textTheme;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
    required this.colors,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: colors.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleSmall?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
