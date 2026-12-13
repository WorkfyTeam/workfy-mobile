import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';

class AppChoiceChip extends StatelessWidget {
  final Widget label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool enabled;
  final Color? selectedColor;
  final BorderSide? side;
  final TextStyle? labelStyle;

  const AppChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.enabled = true,
    this.selectedColor,
    this.side,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    final effectiveSelectedColor =
        selectedColor ?? palette.activeFilterBackground;
    final effectiveSide =
        side ??
        BorderSide(
          color: selected ? palette.activeFilterBorder : colors.outlineVariant,
        );
    final effectiveLabelStyle =
        labelStyle ??
        theme.textTheme.labelMedium?.copyWith(
          color: selected ? colors.primary : colors.onSurface,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        );

    return ChoiceChip(
      label: label,
      selected: selected,
      onSelected: enabled ? onSelected : null,
      selectedColor: effectiveSelectedColor,
      side: effectiveSide,
      labelStyle: effectiveLabelStyle,
    );
  }
}
