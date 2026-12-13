import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/confirm_action_dialog.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/empty_state_view.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/applications/presentation/widgets/business_owner/owner_job_card.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/generated/l10n.dart';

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
    final l10n = S.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: l10n.deleteJobConfirmTitle,
      message: l10n.deleteJobConfirmMessage(job.title),
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      isDestructive: true,
    );

    if (confirmed && mounted) {
      context.read<JobsBloc>().add(JobDeleteRequested(job.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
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
                l10n.postedJobsAndApplicants,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.selectJobToViewApplicants,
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
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(l10n.jobDeletedSuccess)));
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
                          title: l10n.errorCouldNotConnect,
                          message: state.failure.message,
                          onRetry: _fetchMyJobs,
                        )
                      : CustomErrorWidget(
                          title: l10n.error,
                          message: state.failure.message,
                          onRetry: _fetchMyJobs,
                        );
                }

                if (state is JobsLoaded || state is JobDeletedSuccess) {
                  final jobs = state is JobsLoaded
                      ? state.jobs
                      : (state as JobDeletedSuccess).jobs;
                  if (jobs.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.business_center_outlined,
                      title: l10n.noJobsPostedYet,
                      subtitle: l10n.postJobEmptySubtitle,
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _fetchMyJobs(),
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: jobs.length,
                      itemBuilder: (context, index) {
                        final job = jobs[index];
                        return OwnerJobCard(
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
