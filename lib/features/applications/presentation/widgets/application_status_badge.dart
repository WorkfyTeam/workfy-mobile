import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/status_badge.dart';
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

    return StatusBadge(
      label: label,
      foregroundColor: textColor,
      backgroundColor: bgColor,
      borderColor: textColor.withAlpha(60),
      fontSize: fontSize,
      borderRadius: 12,
    );
  }
}
