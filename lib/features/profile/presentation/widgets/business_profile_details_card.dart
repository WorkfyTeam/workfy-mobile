import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class BusinessProfileDetailsCard extends StatelessWidget {
  final BusinessProfileEntity? business;

  const BusinessProfileDetailsCard({super.key, required this.business});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoTile(
            icon: Icons.business_rounded,
            label: l10n.businessName,
            value: business?.businessName ?? l10n.notSpecified,
            colors: colors,
            textTheme: textTheme,
          ),
          const Divider(),
          _InfoTile(
            icon: Icons.category_outlined,
            label: l10n.industry,
            value: business?.industry ?? l10n.notSpecified,
            colors: colors,
            textTheme: textTheme,
          ),
          const Divider(),
          _InfoTile(
            icon: Icons.location_on_outlined,
            label: l10n.locationLabel,
            value: business?.location ?? l10n.notSpecified,
            colors: colors,
            textTheme: textTheme,
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final ColorScheme colors;
  final TextTheme textTheme;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.colors,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: colors.primary),
      title: Text(
        label,
        style: textTheme.bodySmall?.copyWith(color: colors.outline),
      ),
      subtitle: Text(
        value,
        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
