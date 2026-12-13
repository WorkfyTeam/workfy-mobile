import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/theme/app_colors.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';
import 'package:workbridge/generated/l10n.dart';

class SkillsAndPreferences extends StatefulWidget {
  final VoidCallback? onNext;

  const SkillsAndPreferences({super.key, this.onNext});

  @override
  State<SkillsAndPreferences> createState() => _SkillsAndPreferencesState();
}

class _SkillsAndPreferencesState extends State<SkillsAndPreferences> {
  final List<SkillEntity> _selectedSkills = [];
  final List<JobType> _selectedJobTypes = [JobType.partTime];

  @override
  void initState() {
    super.initState();
    context.read<CompleteProfileBloc>().add(const FetchSkillsRequested());
  }

  void _submitPreferences() {
    final skillIds = _selectedSkills.map((s) => s.id).toList();
    context.read<CompleteProfileBloc>().add(
      UpdateSeekerProfileRequested(
        jobPreferences: _selectedJobTypes,
        skillIds: skillIds,
      ),
    );
  }

  void _toggleJobType(JobType type) {
    setState(() {
      if (_selectedJobTypes.contains(type)) {
        if (_selectedJobTypes.length > 1) {
          _selectedJobTypes.remove(type);
        }
      } else {
        _selectedJobTypes.add(type);
      }
    });
  }

  void _showSkillPicker({
    required BuildContext context,
    required List<SkillEntity> availableSkills,
  }) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Select Skills',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: availableSkills.length,
                  itemBuilder: (context, index) {
                    final skill = availableSkills[index];
                    final isSelected = _selectedSkills.any(
                      (s) => s.id == skill.id,
                    );
                    return ListTile(
                      title: Text(skill.name),
                      subtitle: skill.category != null
                          ? Text(skill.category!)
                          : null,
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.primary,
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _selectedSkills.removeWhere(
                              (s) => s.id == skill.id,
                            );
                          } else {
                            _selectedSkills.add(skill);
                          }
                        });
                        Navigator.pop(sheetContext);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return BlocListener<CompleteProfileBloc, CompleteProfileState>(
      listener: (context, state) {
        if (state is SeekerProfileUpdated) {
          if (widget.onNext != null) widget.onNext!();
        }
      },
      child: BlocBuilder<CompleteProfileBloc, CompleteProfileState>(
        builder: (context, state) {
          List<SkillEntity> availableSkills = [];
          if (state is SkillsLoaded) {
            availableSkills = state.skills;
          }

          final isLoading = state is CompleteProfileLoading;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.jobPreferencesSkills,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.jobPreferencesSkillsSubtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.outline,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'Job Types Preferred',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: JobType.values.map((type) {
                  final isSelected = _selectedJobTypes.contains(type);
                  return FilterChip(
                    label: Text(type.label(l10n)),
                    selected: isSelected,
                    onSelected: (_) => _toggleJobType(type),
                    selectedColor: colors.primaryContainer,
                    labelStyle: TextStyle(
                      color: isSelected ? colors.primary : colors.onSurface,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 28),

              Text(
                'Your Skills',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              if (_selectedSkills.isEmpty)
                Text(
                  'No skills selected yet. Tap below to pick from available skills.',
                  style: textTheme.bodySmall?.copyWith(color: colors.outline),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedSkills.map((skill) {
                    return Chip(
                      label: Text(skill.name),
                      deleteIcon: const Icon(Icons.close_rounded, size: 18),
                      onDeleted: () {
                        setState(() {
                          _selectedSkills.removeWhere((s) => s.id == skill.id);
                        });
                      },
                    );
                  }).toList(),
                ),

              const SizedBox(height: 16),

              CustomPaint(
                painter: const _DashedBorderPainter(
                  color: AppColors.primary,
                  borderRadius: 14,
                ),
                child: InkWell(
                  onTap: () => _showSkillPicker(
                    context: context,
                    availableSkills: availableSkills,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    height: 52,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_circle_outline_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.addAnotherSkill,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              AppButton.primary(
                text: l10n.continueKeyword,
                isLoading: isLoading,
                onPressed: _submitPreferences,
                borderRadius: BorderRadius.circular(28),
                height: 52,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;

  const _DashedBorderPainter({required this.color, this.borderRadius = 14.0})
    : dashSpace = 4.0,
      dashWidth = 6.0,
      strokeWidth = 1.2;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.borderRadius != borderRadius;
  }
}
