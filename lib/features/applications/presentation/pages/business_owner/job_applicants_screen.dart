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
import 'package:workbridge/features/applications/presentation/widgets/business_owner/applicant_card.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class JobApplicantsScreen extends StatefulWidget {
  final JobEntity job;

  const JobApplicantsScreen({super.key, required this.job});

  @override
  State<JobApplicantsScreen> createState() => _JobApplicantsScreenState();
}

class _JobApplicantsScreenState extends State<JobApplicantsScreen> {
  ApplicationStatus? _selectedStatus;

  final List<ApplicationStatus?> _filters = const [
    null,
    ApplicationStatus.applied,
    ApplicationStatus.accepted,
    ApplicationStatus.rejected,
  ];

  @override
  void initState() {
    super.initState();
    _fetchApplicants();
  }

  void _fetchApplicants() {
    context.read<ApplicationsBloc>().add(
      LoadJobApplicantsEvent(jobId: widget.job.id, status: _selectedStatus),
    );
  }

  void _onFilterSelected(ApplicationStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
    _fetchApplicants();
  }

  void _openApplicantDetails(ApplicationEntity application) {
    context.push<void>(AppRoutes.applicantDetails, extra: application);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.jobApplicants),
            Text(
              widget.job.title,
              style: textTheme.bodySmall?.copyWith(color: colors.outline),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: _filters.map((filter) {
                final isSelected = _selectedStatus == filter;
                final label = switch (filter) {
                  null => l10n.allJobs,
                  ApplicationStatus.applied => l10n.statusApplied,
                  ApplicationStatus.accepted => l10n.statusAccepted,
                  ApplicationStatus.rejected => l10n.statusRejected,
                  ApplicationStatus.withdrawn => l10n.statusWithdrawn,
                  ApplicationStatus.completed => l10n.statusCompleted,
                };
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
          const SizedBox(height: 4),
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
                  current is JobApplicantsLoaded ||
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
                          onRetry: _fetchApplicants,
                        )
                      : CustomErrorWidget(
                          title: l10n.error,
                          message: state.failure.message,
                          onRetry: _fetchApplicants,
                        );
                }

                if (state is JobApplicantsLoaded) {
                  if (state.applicants.isEmpty) {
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
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.noApplicantsFoundSub,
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
                    onRefresh: () async => _fetchApplicants(),
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: state.applicants.length,
                      itemBuilder: (context, index) {
                        final applicant = state.applicants[index];
                        return ApplicantCard(
                          application: applicant,
                          onTap: () => _openApplicantDetails(applicant),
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
