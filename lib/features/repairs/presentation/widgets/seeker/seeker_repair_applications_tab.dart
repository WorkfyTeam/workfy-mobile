import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/seeker_repair_application_card.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerRepairApplicationsTab extends StatefulWidget {
  const SeekerRepairApplicationsTab({super.key});

  @override
  State<SeekerRepairApplicationsTab> createState() =>
      _SeekerRepairApplicationsTabState();
}

class _SeekerRepairApplicationsTabState
    extends State<SeekerRepairApplicationsTab> {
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
    _fetchApplications();
  }

  void _fetchApplications() {
    context.read<RepairsBloc>().add(
      LoadMyRepairApplicationsEvent(status: _selectedStatus),
    );
  }

  void _onFilterSelected(RepairApplicationStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
    _fetchApplications();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        // Status Filter Chips Bar
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: _filters.map((filter) {
              final isSelected = _selectedStatus == filter;
              final label = filter == null ? l10n.allPosts : filter.label(l10n);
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
          child: BlocConsumer<RepairsBloc, RepairsState>(
            listener: (context, state) {
              if (state is RepairApplicationActionSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
                _fetchApplications();
              } else if (state is RepairCompletedSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.repairMarkedCompletedSuccess)),
                );
                _fetchApplications();
              } else if (state is RepairsFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.failure.message)));
              }
            },
            buildWhen: (previous, current) =>
                current is RepairsLoading ||
                current is MyRepairApplicationsLoaded ||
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
                        onRetry: _fetchApplications,
                      )
                    : CustomErrorWidget(
                        title: l10n.error,
                        message: state.failure.message,
                        onRetry: _fetchApplications,
                      );
              }

              if (state is MyRepairApplicationsLoaded) {
                if (state.applications.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.feed_outlined,
                            size: 64,
                            color: colors.outline,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.noApplicationsFound,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.noApplicationsFoundSub,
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
                  onRefresh: () async => _fetchApplications(),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 95),
                    itemCount: state.applications.length,
                    itemBuilder: (context, index) {
                      final app = state.applications[index];
                      return SeekerRepairApplicationCard(
                        application: app,
                        onWithdraw: () {
                          context.read<RepairsBloc>().add(
                            WithdrawRepairApplicationEvent(app.id),
                          );
                        },
                        onComplete: () {
                          final requestId = app.request?.id ?? app.requestId;
                          if (requestId != null) {
                            context.read<RepairsBloc>().add(
                              CompleteRepairEvent(requestId),
                            );
                          }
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
    );
  }
}
