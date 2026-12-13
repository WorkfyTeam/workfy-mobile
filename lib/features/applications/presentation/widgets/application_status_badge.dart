import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/generated/l10n.dart';

class ApplicationStatusBadge extends StatelessWidget {
  final ApplicationStatus status;
  final double fontSize;

  const ApplicationStatusBadge({
    super.key,
    required this.status,
    this.fontSize = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = S.of(context);

    final (Color bgColor, Color textColor, String label) = switch (status) {
      ApplicationStatus.applied => (
        Colors.blue.withAlpha(30),
        Colors.blue.shade700,
        status.label(l10n),
      ),
      ApplicationStatus.accepted => (
        Colors.green.withAlpha(30),
        Colors.green.shade700,
        status.label(l10n),
      ),
      ApplicationStatus.rejected => (
        Colors.red.withAlpha(30),
        Colors.red.shade700,
        status.label(l10n),
      ),
      ApplicationStatus.withdrawn => (
        theme.colorScheme.surfaceContainerHighest,
        theme.colorScheme.outline,
        status.label(l10n),
      ),
      ApplicationStatus.completed => (
        Colors.teal.withAlpha(30),
        Colors.teal.shade700,
        status.label(l10n),
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textColor.withAlpha(60), width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
