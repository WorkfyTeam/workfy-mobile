import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';

class RepairStatusBadge extends StatelessWidget {
  final RepairStatus status;
  const RepairStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = switch (status) {
      RepairStatus.open => colors.primary,
      RepairStatus.assigned => colors.tertiary,
      RepairStatus.completed => Colors.green,
      RepairStatus.cancelled => colors.error,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.value,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
