import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_card.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/seeker_repair_card.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairsFeedTab extends StatefulWidget {
  const RepairsFeedTab({super.key});

  @override
  State<RepairsFeedTab> createState() => _RepairsFeedTabState();
}

class _RepairsFeedTabState extends State<RepairsFeedTab> {
  final _searchController = TextEditingController();
  String? _selectedLocation;
  String? _selectedSkillId;
  double? _minBudget;

  @override
  void initState() {
    super.initState();
    _fetchOpenRepairs();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetchOpenRepairs() {
    final query = _searchController.text.trim();
    context.read<RepairsBloc>().add(
          LoadOpenRepairsEvent(
            search: query.isEmpty ? null : query,
            location: _selectedLocation,
            skillId: _selectedSkillId,
            minBudget: _minBudget,
            page: 1,
          ),
        );
  }

  void _openFilterBottomSheet() {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final locationController = TextEditingController(text: _selectedLocation ?? '');
    final minBudgetController = TextEditingController(text: _minBudget != null ? _minBudget!.toStringAsFixed(0) : '');
    String? tempSkillId = _selectedSkillId;

    // Fetch skills if not loaded
    context.read<JobsBloc>().add(const JobSkillsFetched());

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 24,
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
                    controller: locationController,
                    label: l10n.locationLabel,
                    hint: l10n.locationHint,
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    controller: minBudgetController,
                    label: l10n.minBudgetLabel,
                    hint: 'e.g. 200',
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
                            final isSelected = tempSkillId == skill.id;
                            return ChoiceChip(
                              showCheckmark: false,
                              label: Text(skill.name),
                              selected: isSelected,
                              onSelected: (selected) {
                                setSheetState(() {
                                  tempSkillId = selected ? skill.id : null;
                                });
                              },
                              selectedColor: colors.primaryContainer,
                              labelStyle: TextStyle(
                                color: isSelected
                                    ? colors.onPrimaryContainer
                                    : colors.onSurfaceVariant,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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
                          onPressed: () {
                            setState(() {
                              _selectedLocation = null;
                              _selectedSkillId = null;
                              _minBudget = null;
                            });
                            Navigator.pop(sheetContext);
                            _fetchOpenRepairs();
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          text: l10n.applyFilters,
                          onPressed: () {
                            final parsedMinBudget = double.tryParse(minBudgetController.text.trim());
                            final parsedLocation = locationController.text.trim();

                            setState(() {
                              _selectedLocation = parsedLocation.isEmpty ? null : parsedLocation;
                              _selectedSkillId = tempSkillId;
                              _minBudget = parsedMinBudget;
                            });

                            Navigator.pop(sheetContext);
                            _fetchOpenRepairs();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: AppTextField.search(
                  hint: l10n.searchJobs,
                  controller: _searchController,
                  onFieldSubmitted: (_) => _fetchOpenRepairs(),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: _openFilterBottomSheet,
                icon: Icon(
                  Icons.filter_list_alt,
                  color: (_selectedLocation != null || _selectedSkillId != null || _minBudget != null)
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surfaceContainer,
                  iconSize: 24,
                  padding: const EdgeInsets.all(14),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<RepairsBloc, RepairsState>(
            buildWhen: (previous, current) =>
                current is RepairsInitial ||
                current is RepairsLoading ||
                current is OpenRepairsLoaded ||
                current is RepairsFailure,
            builder: (context, state) {
              if (state is RepairsInitial || state is RepairsLoading) {
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (_, _) => const RepairCardSkeleton(),
                );
              }

              if (state is RepairsFailure) {
                final isNetwork = state.failure is NetworkFailure;
                return isNetwork
                    ? CustomErrorWidget.network(
                        title: l10n.errorCouldNotConnect,
                        message: state.failure.message,
                        onRetry: _fetchOpenRepairs,
                      )
                    : CustomErrorWidget(
                        title: l10n.error,
                        message: state.failure.message,
                        onRetry: _fetchOpenRepairs,
                      );
              }

              if (state is OpenRepairsLoaded) {
                if (state.repairs.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.home_repair_service_outlined,
                            size: 64,
                            color: colors.outline,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.noRepairsPostedYet,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async => _fetchOpenRepairs(),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 95),
                    itemCount: state.repairs.length,
                    itemBuilder: (context, index) {
                      final repair = state.repairs[index];
                      return SeekerRepairCard(
                        repair: repair,
                        onTap: () => context.push<void>(
                          AppRoutes.seekerRepairDetails,
                          extra: repair.id,
                        ),
                      );
                    },
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
