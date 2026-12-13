import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/empty_state_view.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/home/presentation/pages/home_screen.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_card.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_pagination_control.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_card.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/generated/l10n.dart';

abstract class _FeedItem {
  DateTime get createdAt;

  factory _FeedItem.job(JobEntity job) = _JobFeedItem;
  factory _FeedItem.repair(RepairRequestEntity repair) = _RepairFeedItem;
}

class _JobFeedItem implements _FeedItem {
  final JobEntity job;
  _JobFeedItem(this.job);

  @override
  DateTime get createdAt => job.createdAt;
}

class _RepairFeedItem implements _FeedItem {
  final RepairRequestEntity repair;
  _RepairFeedItem(this.repair);

  @override
  DateTime get createdAt => repair.createdAt;
}

class HomeFeedContent extends StatelessWidget {
  final HomeFeedFilter selectedFilter;
  final ValueChanged<int> onFetchPage;
  final ValueChanged<JobEntity> onOpenJob;
  final ValueChanged<RepairRequestEntity> onOpenRepair;

  const HomeFeedContent({
    super.key,
    required this.selectedFilter,
    required this.onFetchPage,
    required this.onOpenJob,
    required this.onOpenRepair,
  });

  @override
  Widget build(BuildContext context) {
    switch (selectedFilter) {
      case HomeFeedFilter.jobs:
        return _HomeJobsFeed(onFetchPage: onFetchPage, onOpenJob: onOpenJob);
      case HomeFeedFilter.services:
        return _HomeServicesFeed(
          onFetchPage: onFetchPage,
          onOpenRepair: onOpenRepair,
        );
      case HomeFeedFilter.all:
        return _HomeAllFeed(
          onFetchPage: onFetchPage,
          onOpenJob: onOpenJob,
          onOpenRepair: onOpenRepair,
        );
    }
  }
}

class _HomeJobsFeed extends StatelessWidget {
  final ValueChanged<int> onFetchPage;
  final ValueChanged<JobEntity> onOpenJob;

  const _HomeJobsFeed({required this.onFetchPage, required this.onOpenJob});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return BlocBuilder<JobsBloc, JobsState>(
      buildWhen: (previous, current) =>
          current is JobsInitial ||
          current is JobsLoading ||
          current is JobsLoaded ||
          current is JobsFailure,
      builder: (context, state) {
        if (state is JobsInitial || state is JobsLoading) {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (_, _) => const JobCardSkeleton(),
          );
        }

        if (state is JobsFailure) {
          final isNetwork = state.failure is NetworkFailure;
          return isNetwork
              ? CustomErrorWidget.network(
                  title: l10n.errorCouldNotConnect,
                  message: state.failure.message,
                  onRetry: () => onFetchPage(1),
                )
              : CustomErrorWidget(
                  title: l10n.error,
                  message: state.failure.message,
                  onRetry: () => onFetchPage(1),
                );
        }

        if (state is JobsLoaded) {
          if (state.jobs.isEmpty) {
            return EmptyStateView(
              icon: Icons.work_outline_rounded,
              title: l10n.noJobsPostedYet,
            );
          }

          return Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async => onFetchPage(state.currentPage),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: state.jobs.length,
                    itemBuilder: (context, index) => JobCard(
                      job: state.jobs[index],
                      onTap: () => onOpenJob(state.jobs[index]),
                    ),
                  ),
                ),
              ),
              if (state.totalJobs > 10)
                JobPaginationControl(
                  currentPage: state.currentPage,
                  totalPages: state.totalPages,
                  onPageChanged: onFetchPage,
                ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _HomeServicesFeed extends StatelessWidget {
  final ValueChanged<int> onFetchPage;
  final ValueChanged<RepairRequestEntity> onOpenRepair;

  const _HomeServicesFeed({
    required this.onFetchPage,
    required this.onOpenRepair,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return BlocBuilder<RepairsBloc, RepairsState>(
      buildWhen: (previous, current) =>
          current is RepairsInitial ||
          current is RepairsLoading ||
          current is OpenRepairsLoaded ||
          current is RepairsFailure,
      builder: (context, state) {
        if (state is RepairsInitial || state is RepairsLoading) {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (_, _) => const RepairCardSkeleton(),
          );
        }

        if (state is RepairsFailure) {
          final isNetwork = state.failure is NetworkFailure;
          return isNetwork
              ? CustomErrorWidget.network(
                  title: l10n.errorCouldNotConnect,
                  message: state.failure.message,
                  onRetry: () => onFetchPage(1),
                )
              : CustomErrorWidget(
                  title: l10n.error,
                  message: state.failure.message,
                  onRetry: () => onFetchPage(1),
                );
        }

        if (state is OpenRepairsLoaded) {
          if (state.repairs.isEmpty) {
            return EmptyStateView(
              icon: Icons.home_repair_service_rounded,
              title: l10n.noRepairsPostedYet,
            );
          }

          return RefreshIndicator(
            onRefresh: () async => onFetchPage(1),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.repairs.length,
              itemBuilder: (context, index) => RepairCard(
                repair: state.repairs[index],
                onTap: () => onOpenRepair(state.repairs[index]),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _HomeAllFeed extends StatelessWidget {
  final ValueChanged<int> onFetchPage;
  final ValueChanged<JobEntity> onOpenJob;
  final ValueChanged<RepairRequestEntity> onOpenRepair;

  const _HomeAllFeed({
    required this.onFetchPage,
    required this.onOpenJob,
    required this.onOpenRepair,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return BlocBuilder<JobsBloc, JobsState>(
      builder: (context, jobsState) {
        return BlocBuilder<RepairsBloc, RepairsState>(
          builder: (context, repairsState) {
            final isJobsLoading =
                jobsState is JobsInitial || jobsState is JobsLoading;
            final isRepairsLoading =
                repairsState is RepairsInitial ||
                repairsState is RepairsLoading;

            if (isJobsLoading && isRepairsLoading) {
              return ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                itemBuilder: (_, index) => index.isEven
                    ? const JobCardSkeleton()
                    : const RepairCardSkeleton(),
              );
            }

            final jobs = jobsState is JobsLoaded
                ? jobsState.jobs
                : <JobEntity>[];
            final repairs = repairsState is OpenRepairsLoaded
                ? repairsState.repairs
                : <RepairRequestEntity>[];

            final feedItems = <_FeedItem>[
              ...jobs.map((j) => _FeedItem.job(j)),
              ...repairs.map((r) => _FeedItem.repair(r)),
            ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

            if (feedItems.isEmpty && !isJobsLoading && !isRepairsLoading) {
              return EmptyStateView(
                icon: Icons.grid_view_rounded,
                title: l10n.noJobsPostedYet,
              );
            }

            return RefreshIndicator(
              onRefresh: () async => onFetchPage(1),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: feedItems.length,
                itemBuilder: (context, index) {
                  final item = feedItems[index];
                  if (item is _JobFeedItem) {
                    return JobCard(
                      job: item.job,
                      onTap: () => onOpenJob(item.job),
                    );
                  } else if (item is _RepairFeedItem) {
                    return RepairCard(
                      repair: item.repair,
                      onTap: () => onOpenRepair(item.repair),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            );
          },
        );
      },
    );
  }
}
