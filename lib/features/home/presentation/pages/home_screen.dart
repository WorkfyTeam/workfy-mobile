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
import 'package:workbridge/features/home/presentation/pages/widgets/job_card.dart';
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

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthCurrentUserRequested());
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
    context.push<void>(AppRoutes.applyToJob, extra: job);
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
          if (state.user.role == Role.businessOwner) {
            context.read<JobsBloc>().add(const MyJobsFetched());
          }
        }
      },
      child: Scaffold(
        bottomNavigationBar: Container(
          height: 80,
          decoration: BoxDecoration(
            color: colors.surface,
            boxShadow: [BoxShadow(color: colors.shadow.withAlpha(20), blurRadius: 10, offset: const Offset(0, -5))],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.home_rounded, color: colors.primary),
                    ),
                    Text(l10n.home, style: textTheme.bodySmall?.copyWith(color: colors.primary)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.bookmark_outline_rounded, color: colors.outline),
                    ),
                    Text(l10n.saved, style: textTheme.bodySmall?.copyWith(color: colors.outline)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.feed_outlined, color: colors.outline),
                    ),
                    Text(l10n.applications, style: textTheme.bodySmall?.copyWith(color: colors.outline)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.message_outlined, color: colors.outline),
                    ),
                    Text(l10n.messages, style: textTheme.bodySmall?.copyWith(color: colors.outline)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.person_outline_rounded, color: colors.outline),
                    ),
                    Text(l10n.profile, style: textTheme.bodySmall?.copyWith(color: colors.outline)),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 40, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.appName, style: textTheme.headlineMedium?.copyWith(color: colors.onPrimaryContainer)),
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

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(isBusinessOwner ? l10n.myPostedJobs : l10n.exploreOpportunities, style: textTheme.titleSmall?.copyWith(color: colors.onSurfaceVariant)),
                          if (isBusinessOwner)
                            TextButton.icon(
                              onPressed: _openPostJob,
                              icon: const Icon(Icons.add_business_rounded, size: 18),
                              label: Text(l10n.postAJob),
                              style: TextButton.styleFrom(visualDensity: VisualDensity.compact, padding: const EdgeInsets.symmetric(horizontal: 8)),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField.search(hint: l10n.searchJobs, controller: _searchController, onChanged: (value) {}, onFieldSubmitted: (value) {}),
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
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  if (authState is AuthAuthenticated && authState.user.role == Role.jobSeeker) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.work_history_outlined, size: 64, color: colors.outline),
                            const SizedBox(height: 16),
                            Text(l10n.publicJobsFeedComingSoon, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(
                              l10n.weCurrentlyExpandingJobMarketplaceForJobSeekers,
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall?.copyWith(color: colors.outline),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return BlocBuilder<JobsBloc, JobsState>(
                    buildWhen: (previous, current) => current is JobsInitial || current is JobsLoading || current is JobsLoaded || current is JobsFailure,
                    builder: (context, state) {
                      if (state is JobsInitial || state is JobsLoading) {
                        return ListView.builder(physics: const NeverScrollableScrollPhysics(), itemCount: 3, itemBuilder: (_, _) => const JobCardSkeleton());
                      }

                      if (state is JobsFailure) {
                        final isNetwork = state.failure is NetworkFailure;
                        return isNetwork ? CustomErrorWidget.network(title: l10n.errorCouldNotConnect, message: state.failure.message, onRetry: () => context.read<JobsBloc>().add(const MyJobsFetched())) : CustomErrorWidget(title: l10n.error, message: state.failure.message, onRetry: () => context.read<JobsBloc>().add(const MyJobsFetched()));
                      }

                      if (state is JobsLoaded) {
                        if (state.jobs.isEmpty) {
                          return Center(child: Text(l10n.noJobsPostedYet, style: textTheme.bodyMedium));
                        }

                        return RefreshIndicator(
                          onRefresh: () async {
                            context.read<JobsBloc>().add(const MyJobsFetched());
                          },
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: state.jobs.length,
                            itemBuilder: (context, index) => JobCard(job: state.jobs[index], onTap: () => _openApplication(context, state.jobs[index])),
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
