import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';

class AppPhoneInputField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final TextEditingController? phoneController;
  final TextEditingController? countryCodeController;
  final String initialCountryCode;
  final bool enabled;
  final bool isRequired;
  final double borderRadius;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const AppPhoneInputField({
    super.key,
    this.label,
    this.hint = '--- ---- ----',
    this.helperText,
    this.phoneController,
    this.countryCodeController,
    this.initialCountryCode = '+20',
    this.enabled = true,
    this.isRequired = false,
    this.borderRadius = 14.0,
    this.validator,
    this.onChanged,
  });

  @override
  State<AppPhoneInputField> createState() => _AppPhoneInputFieldState();
}

class _AppPhoneInputFieldState extends State<AppPhoneInputField> {
  late TextEditingController _countryCodeController;
  bool _createdInternalCountryCodeController = false;

  @override
  void initState() {
    super.initState();
    if (widget.countryCodeController != null) {
      _countryCodeController = widget.countryCodeController!;
    } else {
      _countryCodeController = TextEditingController(
        text: widget.initialCountryCode,
      );
      _createdInternalCountryCodeController = true;
    }
  }

  @override
  void dispose() {
    if (_createdInternalCountryCodeController) {
      _countryCodeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;
    final isDark = theme.brightness == Brightness.dark;
    final effectiveRadius = BorderRadius.circular(widget.borderRadius);

    final fillColor = isDark
        ? (widget.enabled
              ? colors.surfaceContainerHigh
              : colors.surfaceContainerLow)
        : (widget.enabled
              ? colors.surfaceContainer
              : colors.surfaceContainerHigh);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          RichText(
            text: TextSpan(
              text: widget.label!,
              style: textTheme.labelLarge,
              children: [
                if (widget.isRequired)
                  TextSpan(
                    text: ' *',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: palette.dangerForeground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Editable Country Code Field
            SizedBox(
              width: 85,
              child: TextFormField(
                controller: _countryCodeController,
                enabled: widget.enabled,
                keyboardType: TextInputType.phone,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: widget.enabled
                      ? colors.onSurface
                      : colors.onSurfaceVariant,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[\+0-9]')),
                  LengthLimitingTextInputFormatter(5),
                ],
                decoration: InputDecoration(
                  filled: true,
                  fillColor: fillColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(color: colors.primary, width: 1.5),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Phone Number Input Field
            Expanded(
              child: TextFormField(
                controller: widget.phoneController,
                validator: widget.validator,
                enabled: widget.enabled,
                keyboardType: TextInputType.phone,
                onChanged: widget.onChanged,
                cursorColor: colors.primary,
                cursorWidth: 1.5,
                style: textTheme.bodyLarge?.copyWith(
                  color: widget.enabled
                      ? colors.onSurface
                      : colors.onSurfaceVariant,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  helperText: widget.helperText,
                  filled: true,
                  fillColor: fillColor,
                  hintStyle: TextStyle(
                    fontFamily: 'Inter',
                    color: colors.outline,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 20 / 14,
                  ),
                  helperStyle: TextStyle(
                    fontFamily: 'Inter',
                    color: colors.outline,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                  errorStyle: TextStyle(
                    fontFamily: 'Inter',
                    color: palette.dangerForeground,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(color: colors.primary, width: 1.5),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: palette.dangerForeground,
                      width: 1.0,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: palette.dangerForeground,
                      width: 1.5,
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: effectiveRadius,
                    borderSide: BorderSide(
                      color: colors.outlineVariant,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
