import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';
import 'package:workbridge/features/applications/presentation/widgets/job_seeker/seeker_application_card.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerApplicationsView extends StatefulWidget {
  const SeekerApplicationsView({super.key});

  @override
  State<SeekerApplicationsView> createState() => _SeekerApplicationsViewState();
}

class _SeekerApplicationsViewState extends State<SeekerApplicationsView> {
  ApplicationStatus? _selectedStatus;

  final List<ApplicationStatus?> _filters = const [
    null,
    ApplicationStatus.applied,
    ApplicationStatus.accepted,
    ApplicationStatus.rejected,
    ApplicationStatus.withdrawn,
  ];

  @override
  void initState() {
    super.initState();
    _fetchApplications();
  }

  void _fetchApplications() {
    context.read<ApplicationsBloc>().add(
      LoadMyApplicationsEvent(status: _selectedStatus),
    );
  }

  void _onFilterSelected(ApplicationStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
    _fetchApplications();
  }

  void _openDetails(ApplicationEntity application) {
    context.push<void>(AppRoutes.seekerApplicationDetails, extra: application);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            l10n.myApplications,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: _filters.map((filter) {
              final isSelected = _selectedStatus == filter;
              final label = filter == null ? l10n.allJobs : filter.label(l10n);
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 8.0),
                child: ChoiceChip(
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
        const SizedBox(height: 8),
        Expanded(
          child: BlocConsumer<ApplicationsBloc, ApplicationsState>(
            listener: (context, state) {
              if (state is ApplicationActionSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            buildWhen: (previous, current) =>
                current is ApplicationsLoading ||
                current is MyApplicationsLoaded ||
                current is ApplicationsFailure,
            builder: (context, state) {
              if (state is ApplicationsLoading) {
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (_, index) => const JobCardSkeleton(),
                );
              }

              if (state is ApplicationsFailure) {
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

              if (state is MyApplicationsLoaded) {
                if (state.applications.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 64,
                            color: colors.outline,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.noApplicationsFound,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.noApplicationsFoundSub,
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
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
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: state.applications.length,
                    itemBuilder: (context, index) {
                      final app = state.applications[index];
                      return SeekerApplicationCard(
                        application: app,
                        onTap: () => _openDetails(app),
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
