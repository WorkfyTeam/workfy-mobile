import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_card.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/job_pagination_control.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeView();
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final _searchController = TextEditingController();
  bool _showMyJobsOnly = false;

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthCurrentUserRequested());
    context.read<JobsBloc>().add(JobsFetched(page: 1, isMyJobsOnly: _showMyJobsOnly));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleLogout() async {
    context.read<AuthBloc>().add(AuthLogoutRequested());
  }

  Future<void> _openPostJob() async {
    await context.push<void>(AppRoutes.postJob);
  }

  void _openApplication(BuildContext context, JobEntity job) {
    final authState = context.read<AuthBloc>().state;
    final isBusinessOwner = authState is AuthAuthenticated && authState.user.role == Role.businessOwner;
    if (isBusinessOwner) {
      context.push<void>(AppRoutes.jobApplicants, extra: job);
    } else {
      context.push<void>(AppRoutes.applyToJob, extra: job);
    }
  }

  void _fetchJobsForPage(int page) {
    context.read<JobsBloc>().add(JobsFetched(page: page, isMyJobsOnly: _showMyJobsOnly, search: _searchController.text));
  }

  void _onFilterToggled(bool isMyJobsOnly) {
    setState(() {
      _showMyJobsOnly = isMyJobsOnly;
    });
    _fetchJobsForPage(1);
  }

  void _onSearchSubmitted(String value) {
    _fetchJobsForPage(1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go(AppRoutes.login);
        } else if (state is AuthAuthenticated) {
          _fetchJobsForPage(1);
        }
      },
      child: Scaffold(
        bottomNavigationBar: const AppNavigationBar(),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.appName,
                          style: textTheme.headlineMedium?.copyWith(color: colors.onPrimaryContainer, fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            IconButton(onPressed: _handleLogout, icon: const Icon(Icons.logout_rounded)),
                            ClipRRect(borderRadius: BorderRadius.circular(100), child: Image.asset(AppAssets.defaultUserProfile, height: 40, width: 40)),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, authState) {
                        final userName = authState is AuthAuthenticated ? authState.user.firstName : '';
                        final roleLabel = authState is AuthAuthenticated ? (authState.user.role == Role.businessOwner ? 'Business Owner' : 'Job Seeker') : '';
                        final isVerified = authState is AuthAuthenticated ? authState.user.isVerified : false;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text("👋 ${l10n.hello}, $userName", style: textTheme.headlineMedium),
                                if (isVerified) ...[const SizedBox(width: 6), const Icon(Icons.verified_rounded, color: Colors.blue, size: 20)],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              roleLabel,
                              style: textTheme.bodySmall?.copyWith(color: colors.outline, fontWeight: FontWeight.w600),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, authState) {
                        final isBusinessOwner = authState is AuthAuthenticated && authState.user.role == Role.businessOwner;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _showMyJobsOnly ? l10n.myPostedJobs : l10n.exploreOpportunities,
                                  style: textTheme.titleSmall?.copyWith(color: colors.onSurfaceVariant, fontWeight: FontWeight.bold),
                                ),
                                if (isBusinessOwner)
                                  TextButton.icon(
                                    onPressed: _openPostJob,
                                    icon: const Icon(Icons.add_business_rounded, size: 18),
                                    label: Text(l10n.postAJob),
                                    style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 8)),
                                  ),
                              ],
                            ),
                            if (isBusinessOwner) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  ChoiceChip(
                                    label: Text(l10n.allJobs),
                                    selected: !_showMyJobsOnly,
                                    onSelected: (_) => _onFilterToggled(false),
                                    selectedColor: colors.primaryContainer,
                                    labelStyle: TextStyle(color: !_showMyJobsOnly ? colors.onPrimaryContainer : colors.onSurfaceVariant, fontWeight: !_showMyJobsOnly ? FontWeight.bold : FontWeight.normal),
                                  ),
                                  const SizedBox(width: 8),
                                  ChoiceChip(
                                    label: Text(l10n.myPostedJobsOnly),
                                    selected: _showMyJobsOnly,
                                    onSelected: (_) => _onFilterToggled(true),
                                    selectedColor: colors.primaryContainer,
                                    labelStyle: TextStyle(color: _showMyJobsOnly ? colors.onPrimaryContainer : colors.onSurfaceVariant, fontWeight: _showMyJobsOnly ? FontWeight.bold : FontWeight.normal),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField.search(hint: l10n.searchJobs, controller: _searchController, onFieldSubmitted: _onSearchSubmitted),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.filter_list_alt),
                          style: IconButton.styleFrom(
                            backgroundColor: colors.surfaceContainer,
                            iconSize: 26,
                            padding: const EdgeInsets.all(14),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: BlocBuilder<JobsBloc, JobsState>(
                  buildWhen: (previous, current) => current is JobsInitial || current is JobsLoading || current is JobsLoaded || current is JobsFailure,
                  builder: (context, state) {
                    if (state is JobsInitial || state is JobsLoading) {
                      return ListView.builder(physics: const NeverScrollableScrollPhysics(), itemCount: 3, itemBuilder: (_, index) => const JobCardSkeleton());
                    }

                    if (state is JobsFailure) {
                      final isNetwork = state.failure is NetworkFailure;
                      return isNetwork ? CustomErrorWidget.network(title: l10n.errorCouldNotConnect, message: state.failure.message, onRetry: () => _fetchJobsForPage(1)) : CustomErrorWidget(title: l10n.error, message: state.failure.message, onRetry: () => _fetchJobsForPage(1));
                    }

                    if (state is JobsLoaded) {
                      if (state.jobs.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.work_outline_rounded, size: 64, color: colors.outline),
                                const SizedBox(height: 16),
                                Text(l10n.noJobsPostedYet, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: [
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                _fetchJobsForPage(state.currentPage);
                              },
                              child: ListView.builder(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                itemCount: state.jobs.length,
                                itemBuilder: (context, index) => JobCard(job: state.jobs[index], onTap: () => _openApplication(context, state.jobs[index])),
                              ),
                            ),
                          ),
                          if (state.totalJobs > 10) JobPaginationControl(currentPage: state.currentPage, totalPages: state.totalPages, onPageChanged: (page) => _fetchJobsForPage(page)),
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
