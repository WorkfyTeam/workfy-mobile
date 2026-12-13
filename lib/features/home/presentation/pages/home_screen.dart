import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_feed_content.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_header.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_search_filter_bar.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/repair_details_bottom_sheet.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/homeowner_home_view.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/repairs_feed_tab.dart';
import 'package:workbridge/generated/l10n.dart';

enum HomeFeedFilter { all, jobs, services }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isHomeowner =
            state is AuthAuthenticated && state.user.role == Role.homeowner;
        if (isHomeowner) {
          return const Scaffold(
            body: SafeArea(
              child: Stack(
                children: [
                  Positioned.fill(bottom: 60.0, child: HomeownerHomeView()),
                  PositionedDirectional(
                    start: 0,
                    end: 0,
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
      setState(() => _selectedFilter = filter);
      _fetchData(page: 1);
    }
  }

  void _onMyJobsFilterToggled(bool isMyJobsOnly) {
    setState(() => _showMyJobsOnly = isMyJobsOnly);
    _fetchData(page: 1);
  }

  void _onSearchSubmitted(String value) {
    _fetchData(page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final isJobSeeker =
        authState is AuthAuthenticated && authState.user.role == Role.jobSeeker;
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
        Expanded(
          child: HomeFeedContent(
            selectedFilter: _selectedFilter,
            onFetchPage: (page) => _fetchData(page: page),
            onOpenJob: (job) => _openJobApplication(context, job),
            onOpenRepair: (repair) => _openRepairDetails(context, repair),
          ),
        ),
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
              Positioned.fill(
                bottom: 60.0,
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
                                  labelStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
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
              const PositionedDirectional(
                start: 0,
                end: 0,
                bottom: 0,
                child: AppNavigationBar(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
