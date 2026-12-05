import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';

class FieldLabel extends StatelessWidget {
  final String label;
  final bool isRequired;

  const FieldLabel({
    super.key,
    required this.label,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return RichText(
      text: TextSpan(
        text: label,
        style: theme.textTheme.labelLarge,
        children: [
          if (isRequired)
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
    );
  }
}
