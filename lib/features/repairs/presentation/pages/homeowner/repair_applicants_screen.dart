import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/repair_applicant_card.dart';
import 'package:workbridge/generated/l10n.dart';

class RepairApplicantsScreen extends StatefulWidget {
  final RepairRequestEntity repair;

  const RepairApplicantsScreen({super.key, required this.repair});

  @override
  State<RepairApplicantsScreen> createState() => _RepairApplicantsScreenState();
}

class _RepairApplicantsScreenState extends State<RepairApplicantsScreen> {
  RepairApplicationStatus? _selectedStatus;

  final List<RepairApplicationStatus?> _filters = const [
    null,
    RepairApplicationStatus.applied,
    RepairApplicationStatus.accepted,
    RepairApplicationStatus.rejected,
    RepairApplicationStatus.withdrawn,
  ];

  @override
  void initState() {
    super.initState();
    _fetchApplicants();
  }

  void _fetchApplicants() {
    context.read<RepairsBloc>().add(
      LoadRepairApplicantsEvent(
        repairId: widget.repair.id,
        status: _selectedStatus,
      ),
    );
  }

  void _onFilterSelected(RepairApplicationStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
    _fetchApplicants();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.viewApplicantsCount(widget.repair.applicationsCount)),
      ),
      body: Column(
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: _filters.map((filter) {
                final isSelected = _selectedStatus == filter;
                final label = filter == null
                    ? l10n.allPosts
                    : filter.label(l10n);
                return Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8.0),
                  child: ChoiceChip(
                    showCheckmark: false,
                    label: Text(label),
                    selected: isSelected,
                    onSelected: (_) => _onFilterSelected(filter),
                    selectedColor: colors.primaryContainer,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? colors.onPrimaryContainer
                          : colors.onSurfaceVariant,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: BlocBuilder<RepairsBloc, RepairsState>(
              buildWhen: (previous, current) =>
                  current is RepairsLoading ||
                  current is RepairApplicantsLoaded ||
                  current is RepairsFailure,
              builder: (context, state) {
                if (state is RepairsLoading) {
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    itemBuilder: (_, _) => const JobCardSkeleton(),
                  );
                }

                if (state is RepairsFailure) {
                  final isNetwork = state.failure is NetworkFailure;
                  return isNetwork
                      ? CustomErrorWidget.network(
                          title: l10n.errorCouldNotConnect,
                          message: state.failure.message,
                          onRetry: _fetchApplicants,
                        )
                      : CustomErrorWidget(
                          title: l10n.error,
                          message: state.failure.message,
                          onRetry: _fetchApplicants,
                        );
                }

                if (state is RepairApplicantsLoaded) {
                  final applicants = state.applicants;

                  if (applicants.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline_rounded,
                              size: 64,
                              color: colors.outline,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.noApplicantsFound,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.noApplicantsFoundSub,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.outline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _fetchApplicants(),
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: applicants.length,
                      itemBuilder: (context, index) {
                        final applicant = applicants[index];
                        return RepairApplicantCard(
                          applicant: applicant,
                          onTap: () {
                            context.push<void>(
                              AppRoutes.repairApplicantDetails,
                              extra: {
                                'repair': widget.repair,
                                'applicant': applicant,
                              },
                            );
                          },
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
      ),
    );
  }
}
