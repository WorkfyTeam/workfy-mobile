import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/generated/l10n.dart';

class SignupStepCounter extends StatelessWidget {
  final bool showBadgeCounter;
  final int step;
  final int totalSteps;
  final String? stepName;

  const SignupStepCounter({
    super.key,
    this.showBadgeCounter = false,
    required this.step,
    this.totalSteps = 2,
    this.stepName,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<WorkBridgeThemeExtension>()!;
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (showBadgeCounter)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                decoration: BoxDecoration(
                  color: palette.activeFilterBackground,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  l10n.step(step + 1, totalSteps),
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
            if (stepName != null) const SizedBox(width: 12),
            if (stepName != null)
              Expanded(
                child: Text(
                  stepName!,
                  style: textTheme.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: List.generate(totalSteps, (index) {
            final isActive = index <= step;

            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 6,
                margin: EdgeInsetsDirectional.only(
                  end: index < totalSteps - 1 ? 8 : 0,
                ),
                decoration: BoxDecoration(
                  color: isActive ? colors.primary : palette.tagBackground,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
