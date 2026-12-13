import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairsFilterResult {
  final String? location;
  final String? skillId;
  final double? minBudget;

  const RepairsFilterResult({this.location, this.skillId, this.minBudget});
}

class RepairsFilterBottomSheet extends StatefulWidget {
  final String? initialLocation;
  final String? initialSkillId;
  final double? initialMinBudget;

  const RepairsFilterBottomSheet({
    super.key,
    this.initialLocation,
    this.initialSkillId,
    this.initialMinBudget,
  });

  static Future<RepairsFilterResult?> show(
    BuildContext context, {
    String? initialLocation,
    String? initialSkillId,
    double? initialMinBudget,
  }) {
    context.read<JobsBloc>().add(const JobSkillsFetched());
    return showModalBottomSheet<RepairsFilterResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => RepairsFilterBottomSheet(
        initialLocation: initialLocation,
        initialSkillId: initialSkillId,
        initialMinBudget: initialMinBudget,
      ),
    );
  }

  @override
  State<RepairsFilterBottomSheet> createState() =>
      _RepairsFilterBottomSheetState();
}

class _RepairsFilterBottomSheetState extends State<RepairsFilterBottomSheet> {
  late final TextEditingController _locationController;
  late final TextEditingController _minBudgetController;
  String? _tempSkillId;

  @override
  void initState() {
    super.initState();
    _locationController = TextEditingController(
      text: widget.initialLocation ?? '',
    );
    _minBudgetController = TextEditingController(
      text: widget.initialMinBudget != null
          ? widget.initialMinBudget!.toStringAsFixed(0)
          : '',
    );
    _tempSkillId = widget.initialSkillId;
  }

  @override
  void dispose() {
    _locationController.dispose();
    _minBudgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: 20,
        end: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.filterRepairs,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _locationController,
            label: l10n.locationLabel,
            hint: l10n.locationHint,
            prefixIcon: const Icon(Icons.location_on_outlined),
          ),
          const SizedBox(height: 14),
          AppTextField(
            controller: _minBudgetController,
            label: l10n.minBudgetLabel,
            hint: l10n.minBudgetHint,
            keyboardType: TextInputType.number,
            prefixIcon: const Icon(Icons.payments_outlined),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.mainSkill,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          BlocBuilder<JobsBloc, JobsState>(
            builder: (context, jobsState) {
              if (jobsState is JobSkillsLoaded) {
                return Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: jobsState.skills.map((skill) {
                    final isSelected = _tempSkillId == skill.id;
                    return ChoiceChip(
                      showCheckmark: false,
                      label: Text(skill.name),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _tempSkillId = selected ? skill.id : null;
                        });
                      },
                      selectedColor: colors.primaryContainer,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? colors.onPrimaryContainer
                            : colors.onSurfaceVariant,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    );
                  }).toList(),
                );
              }
              return const CircularProgressIndicator.adaptive();
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: AppButton.secondary(
                  text: l10n.clearFilters,
                  onPressed: () =>
                      Navigator.pop(context, const RepairsFilterResult()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  text: l10n.applyFilters,
                  onPressed: () {
                    final parsedMinBudget = double.tryParse(
                      _minBudgetController.text.trim(),
                    );
                    final parsedLocation = _locationController.text.trim();
                    Navigator.pop(
                      context,
                      RepairsFilterResult(
                        location: parsedLocation.isEmpty
                            ? null
                            : parsedLocation,
                        skillId: _tempSkillId,
                        minBudget: parsedMinBudget,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
