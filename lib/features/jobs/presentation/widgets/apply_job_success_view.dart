import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/generated/l10n.dart';

class ApplyJobSuccessView extends StatelessWidget {
  final String jobTitle;

  const ApplyJobSuccessView({super.key, required this.jobTitle});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: palette.successBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 46,
                color: palette.successForeground,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.youAreAllSet,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.yourApplicationForJobRecorded(jobTitle),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            AppButton.primary(
              text: l10n.backToHome,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
