import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_header.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_search_filter_bar.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_card.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_pagination_control.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_card.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_details_bottom_sheet.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/homeowner_home_view.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repairs_feed_tab.dart';
import 'package:workbridge/generated/l10n.dart';

enum HomeFeedFilter { all, jobs, services }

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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isHomeowner =
            state is AuthAuthenticated && state.user.role == Role.homeowner;
        if (isHomeowner) {
          return Scaffold(
            body: SafeArea(
              child: Stack(
                children: const [
                  Padding(
                    padding: EdgeInsets.only(bottom: 60.0),
                    child: Positioned.fill(
                      child: HomeownerHomeView(),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: AppNavigationBar(),
                  ),
                ],
              ),
            ),
          );
        }
        return const _HomeView();
      },
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final _searchController = TextEditingController();
  HomeFeedFilter _selectedFilter = HomeFeedFilter.all;
  bool _showMyJobsOnly = false;

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthCurrentUserRequested());
    _fetchData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetchData({int page = 1}) {
    final search = _searchController.text.trim();
    final query = search.isEmpty ? null : search;

    if (_selectedFilter == HomeFeedFilter.all ||
        _selectedFilter == HomeFeedFilter.jobs) {
      context.read<JobsBloc>().add(
        JobsFetched(page: page, isMyJobsOnly: _showMyJobsOnly, search: query),
      );
    }
    if (_selectedFilter == HomeFeedFilter.all ||
        _selectedFilter == HomeFeedFilter.services) {
      context.read<RepairsBloc>().add(
        LoadOpenRepairsEvent(page: page, search: query),
      );
    }
  }

  Future<void> _openPostJob() async {
    await context.push<void>(AppRoutes.postJob);
  }

  void _openJobApplication(BuildContext context, JobEntity job) {
    final authState = context.read<AuthBloc>().state;
    final isBusinessOwner =
        authState is AuthAuthenticated &&
        authState.user.role == Role.businessOwner;
    if (isBusinessOwner) {
      context.push<void>(AppRoutes.jobApplicants, extra: job);
    } else {
      context.push<void>(AppRoutes.applyToJob, extra: job);
    }
  }

  void _openRepairDetails(BuildContext context, RepairRequestEntity repair) {
    RepairDetailsBottomSheet.show(context, repair);
  }

  void _onFilterTabChanged(HomeFeedFilter filter) {
    if (_selectedFilter != filter) {
      setState(() {
        _selectedFilter = filter;
      });
      _fetchData(page: 1);
    }
  }

  void _onMyJobsFilterToggled(bool isMyJobsOnly) {
    setState(() {
      _showMyJobsOnly = isMyJobsOnly;
    });
    _fetchData(page: 1);
  }

  void _onSearchSubmitted(String value) {
    _fetchData(page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final isJobSeeker = authState is AuthAuthenticated && authState.user.role == Role.jobSeeker;
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;

    final defaultFeedView = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeader(
          onPostJob: _openPostJob,
          selectedFilter: _selectedFilter,
          onFilterChanged: _onFilterTabChanged,
          showMyJobsOnly: _showMyJobsOnly,
          onMyJobsToggled: _onMyJobsFilterToggled,
        ),
        HomeSearchFilterBar(
          searchController: _searchController,
          onFieldSubmitted: _onSearchSubmitted,
          onFilterPressed: () {},
        ),
        Expanded(child: _buildFeedContent(context)),
      ],
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthUnauthenticated) {
              context.go(AppRoutes.login);
            } else if (state is AuthAuthenticated) {
              _fetchData();
            }
          },
        ),
        BlocListener<RepairsBloc, RepairsState>(
          listener: (context, state) {
            if (state is RepairApplicationActionSuccess) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
              _fetchData();
            } else if (state is RepairsFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.failure.message)));
            }
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 60.0),
                child: Positioned.fill(
                  child: isJobSeeker
                      ? DefaultTabController(
                          length: 2,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: colors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: TabBar(
                                    indicator: BoxDecoration(
                                      color: colors.primaryContainer,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    indicatorSize: TabBarIndicatorSize.tab,
                                    labelColor: colors.onPrimaryContainer,
                                    unselectedLabelColor: colors.onSurfaceVariant,
                                    labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                                    tabs: [
                                      Tab(text: l10n.jobs),
                                      Tab(text: l10n.homeRepairs),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: TabBarView(
                                  children: [
                                    defaultFeedView,
                                    const RepairsFeedTab(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      : defaultFeedView,
                ),
              ),
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppNavigationBar(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedContent(BuildContext context) {
    switch (_selectedFilter) {
      case HomeFeedFilter.jobs:
        return _buildJobsFeed(context);
      case HomeFeedFilter.services:
        return _buildServicesFeed(context);
      case HomeFeedFilter.all:
        return _buildAllFeed(context);
    }
  }

  Widget _buildJobsFeed(BuildContext context) {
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
                  onRetry: () => _fetchData(page: 1),
                )
              : CustomErrorWidget(
                  title: l10n.error,
                  message: state.failure.message,
                  onRetry: () => _fetchData(page: 1),
                );
        }

        if (state is JobsLoaded) {
          if (state.jobs.isEmpty) {
            return _buildEmptyState(
              context,
              icon: Icons.work_outline_rounded,
              message: l10n.noJobsPostedYet,
            );
          }

          return Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async => _fetchData(page: state.currentPage),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: state.jobs.length,
                    itemBuilder: (context, index) => JobCard(
                      job: state.jobs[index],
                      onTap: () =>
                          _openJobApplication(context, state.jobs[index]),
                    ),
                  ),
                ),
              ),
              if (state.totalJobs > 10)
                JobPaginationControl(
                  currentPage: state.currentPage,
                  totalPages: state.totalPages,
                  onPageChanged: (page) => _fetchData(page: page),
                ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildServicesFeed(BuildContext context) {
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
                  onRetry: () => _fetchData(page: 1),
                )
              : CustomErrorWidget(
                  title: l10n.error,
                  message: state.failure.message,
                  onRetry: () => _fetchData(page: 1),
                );
        }

        if (state is OpenRepairsLoaded) {
          if (state.repairs.isEmpty) {
            return _buildEmptyState(
              context,
              icon: Icons.home_repair_service_rounded,
              message: l10n.noRepairsPostedYet,
            );
          }

          return RefreshIndicator(
            onRefresh: () async => _fetchData(page: 1),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.repairs.length,
              itemBuilder: (context, index) => RepairCard(
                repair: state.repairs[index],
                onTap: () => _openRepairDetails(context, state.repairs[index]),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildAllFeed(BuildContext context) {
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
            ];

            feedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));

            if (feedItems.isEmpty && !isJobsLoading && !isRepairsLoading) {
              return _buildEmptyState(
                context,
                icon: Icons.grid_view_rounded,
                message: l10n.noJobsPostedYet,
              );
            }

            return RefreshIndicator(
              onRefresh: () async => _fetchData(page: 1),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: feedItems.length,
                itemBuilder: (context, index) {
                  final item = feedItems[index];
                  if (item is _JobFeedItem) {
                    return JobCard(
                      job: item.job,
                      onTap: () => _openJobApplication(context, item.job),
                    );
                  } else if (item is _RepairFeedItem) {
                    return RepairCard(
                      repair: item.repair,
                      onTap: () => _openRepairDetails(context, item.repair),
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

  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String message,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: colors.outline),
            const SizedBox(height: 16),
            Text(
              message,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
