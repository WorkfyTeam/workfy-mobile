import 'package:material_ui/material_ui.dart';

/// Shared pill badge for displaying status labels across features.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color foregroundColor;
  final Color backgroundColor;
  final Color? borderColor;
  final double fontSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final bool uppercase;

  const StatusBadge({
    super.key,
    required this.label,
    required this.foregroundColor,
    required this.backgroundColor,
    this.borderColor,
    this.fontSize = 12.0,
    this.borderRadius = 999.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    this.uppercase = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final displayLabel = uppercase ? label.toUpperCase() : label;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 0.8)
            : null,
      ),
      child: Text(
        displayLabel,
        style: textTheme.labelMedium?.copyWith(
          color: foregroundColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
