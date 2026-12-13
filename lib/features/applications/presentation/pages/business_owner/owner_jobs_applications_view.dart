import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';

class OwnerJobsApplicationsView extends StatefulWidget {
  const OwnerJobsApplicationsView({super.key});

  @override
  State<OwnerJobsApplicationsView> createState() =>
      _OwnerJobsApplicationsViewState();
}

class _OwnerJobsApplicationsViewState extends State<OwnerJobsApplicationsView> {
  @override
  void initState() {
    super.initState();
    _fetchMyJobs();
  }

  void _fetchMyJobs() {
    context.read<JobsBloc>().add(const MyJobsFetched());
  }

  void _openJobApplicants(JobEntity job) {
    context.push<void>(AppRoutes.jobApplicants, extra: job);
  }

  Future<void> _confirmDeleteJob(JobEntity job) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Job?'),
        content: Text(
          'Are you sure you want to delete "${job.title}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<JobsBloc>().add(JobDeleteRequested(job.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Posted Jobs & Applicants',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Select a job to view and manage candidate applications.',
                style: textTheme.bodySmall?.copyWith(color: colors.outline),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: BlocListener<JobsBloc, JobsState>(
            listener: (context, state) {
              if (state is JobDeletedSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Job deleted successfully')),
                );
              } else if (state is JobsFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.failure.message)));
              }
            },
            child: BlocBuilder<JobsBloc, JobsState>(
              buildWhen: (previous, current) =>
                  current is JobsInitial ||
                  current is JobsLoading ||
                  current is JobsLoaded ||
                  current is JobDeletedSuccess ||
                  current is JobsFailure,
              builder: (context, state) {
                if (state is JobsInitial || state is JobsLoading) {
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    itemBuilder: (_, index) => const JobCardSkeleton(),
                  );
                }

                if (state is JobsFailure) {
                  final isNetwork = state.failure is NetworkFailure;
                  return isNetwork
                      ? CustomErrorWidget.network(
                          title: "Couldn't connect",
                          message: state.failure.message,
                          onRetry: _fetchMyJobs,
                        )
                      : CustomErrorWidget(
                          title: 'Error',
                          message: state.failure.message,
                          onRetry: _fetchMyJobs,
                        );
                }

                if (state is JobsLoaded || state is JobDeletedSuccess) {
                  final jobs = state is JobsLoaded
                      ? state.jobs
                      : (state as JobDeletedSuccess).jobs;
                  if (jobs.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.business_center_outlined,
                              size: 64,
                              color: colors.outline,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No Jobs Posted Yet',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Post a job to start receiving applicant submissions.',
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
                    onRefresh: () async => _fetchMyJobs(),
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: jobs.length,
                      itemBuilder: (context, index) {
                        final job = jobs[index];
                        return _OwnerJobCard(
                          job: job,
                          onTap: () => _openJobApplicants(job),
                          onDelete: () => _confirmDeleteJob(job),
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _OwnerJobCard extends StatelessWidget {
  final JobEntity job;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _OwnerJobCard({
    required this.job,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final (
      Color statusBg,
      Color statusColor,
      String statusLabel,
    ) = switch (job.status) {
      JobStatus.open => (
        Colors.green.withAlpha(30),
        Colors.green.shade700,
        'OPEN',
      ),
      JobStatus.filled => (
        Colors.blue.withAlpha(30),
        Colors.blue.shade700,
        'FILLED',
      ),
      JobStatus.closed => (
        colors.surfaceContainerHighest,
        colors.outline,
        'CLOSED',
      ),
    };

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colors.outlineVariant.withAlpha(120)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      job.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: onDelete,
                        tooltip: 'Delete job',
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    job.location,
                    style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.work_outline_rounded,
                    size: 16,
                    color: colors.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    job.jobType.label(l10n),
                    style: textTheme.bodySmall?.copyWith(color: colors.outline),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: colors.outlineVariant.withAlpha(80)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer.withAlpha(120),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.people_alt_outlined,
                          size: 16,
                          color: colors.onPrimaryContainer,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${job.applicationsCount} Applicants',
                          style: textTheme.labelMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'View Applicants',
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: colors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
