import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairApplicationStatusBadge extends StatelessWidget {
  final RepairApplicationStatus status;

  const RepairApplicationStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>();
    final l10n = S.of(context);

    final (Color bg, Color fg, String label) = switch (status) {
      RepairApplicationStatus.applied => (
        colors.primaryContainer,
        colors.onPrimaryContainer,
        l10n.statusApplied,
      ),
      RepairApplicationStatus.accepted => (
        palette?.successBackground ?? Colors.green.shade100,
        palette?.successForeground ?? Colors.green.shade800,
        l10n.statusAccepted,
      ),
      RepairApplicationStatus.rejected => (
        palette?.dangerBackground ?? Colors.red.shade100,
        palette?.dangerForeground ?? Colors.red.shade800,
        l10n.statusRejected,
      ),
      RepairApplicationStatus.withdrawn => (
        colors.surfaceContainerHighest,
        colors.outline,
        l10n.statusWithdrawn,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }
}
