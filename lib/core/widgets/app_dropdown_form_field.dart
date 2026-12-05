import 'package:material_ui/material_ui.dart';

class AppDropdownFormField<T> extends StatelessWidget {
  final T? value;
  final T? initialValue;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool enabled;
  final InputDecoration? decoration;
  final String? Function(T?)? validator;
  final Widget? hint;
  final Widget? icon;

  const AppDropdownFormField({
    super.key,
    this.value,
    this.initialValue,
    required this.items,
    this.onChanged,
    this.enabled = true,
    this.decoration,
    this.validator,
    this.hint,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final defaultDecoration = InputDecoration(
      filled: true,
      fillColor: enabled ? colors.surfaceContainer : colors.surfaceContainerHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),
    );

    return DropdownButtonFormField<T>(
      value: value,
      initialValue: initialValue,
      items: items,
      onChanged: enabled ? onChanged : null,
      decoration: decoration ?? defaultDecoration,
      validator: validator,
      hint: hint,
      icon: icon,
    );
  }
}
