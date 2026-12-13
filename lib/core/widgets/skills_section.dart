import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class SkillsSection extends StatelessWidget {
  final List<SkillEntity> availableSkills;
  final Set<String> selectedSkillIds;
  final bool isLoading;
  final Failure? failure;
  final bool enabled;
  final VoidCallback? onRetry;
  final ValueChanged<Set<String>> onChanged;
  final String? Function(Set<String>?)? validator;
  final String defaultErrorMessage;
  final String noSkillsMessage;
  final String retryLabel;

  const SkillsSection({
    super.key,
    required this.availableSkills,
    required this.selectedSkillIds,
    this.isLoading = false,
    this.failure,
    this.enabled = true,
    this.onRetry,
    required this.onChanged,
    this.validator,
    required this.defaultErrorMessage,
    required this.noSkillsMessage,
    required this.retryLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    if (isLoading && availableSkills.isEmpty) {
      return const _SkillsShimmer();
    }

    if (failure != null && availableSkills.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: colors.error),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                failure!.message.isNotEmpty
                    ? failure!.message
                    : defaultErrorMessage,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: enabled ? onRetry : null,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(retryLabel),
            ),
          ],
        ),
      );
    }

    if (availableSkills.isEmpty) {
      return Text(
        noSkillsMessage,
        style: theme.textTheme.bodySmall?.copyWith(color: colors.outline),
      );
    }

    return FormField<Set<String>>(
      initialValue: Set<String>.from(selectedSkillIds),
      validator: validator,
      builder: (fieldState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableSkills.map((skill) {
                final isSelected = selectedSkillIds.contains(skill.id);
                return FilterChip(
                  label: Text(skill.name),
                  selected: isSelected,
                  onSelected: enabled
                      ? (selected) {
                          final updated = Set<String>.from(selectedSkillIds);
                          if (selected) {
                            updated.add(skill.id);
                          } else {
                            updated.remove(skill.id);
                          }
                          onChanged(updated);
                          fieldState.didChange(updated);
                        }
                      : null,
                  selectedColor: palette.activeFilterBackground,
                  checkmarkColor: colors.primary,
                  side: BorderSide(
                    color: isSelected
                        ? palette.activeFilterBorder
                        : colors.outlineVariant,
                  ),
                  labelStyle: theme.textTheme.labelMedium?.copyWith(
                    color: isSelected ? colors.primary : colors.onSurface,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                );
              }).toList(),
            ),
            if (fieldState.hasError) ...[
              const SizedBox(height: 8),
              Text(
                fieldState.errorText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: palette.dangerForeground,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _SkillsShimmer extends StatelessWidget {
  const _SkillsShimmer();

  @override
  Widget build(BuildContext context) {
    return const Shimmer(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ShimmerBox.pill(width: 84, height: 34),
          ShimmerBox.pill(width: 112, height: 34),
          ShimmerBox.pill(width: 72, height: 34),
          ShimmerBox.pill(width: 96, height: 34),
          ShimmerBox.pill(width: 88, height: 34),
        ],
      ),
    );
  }
}
