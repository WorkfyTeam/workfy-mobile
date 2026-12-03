import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/custom_error_widget.dart';
import 'package:workbridge/core/widgets/shimmer_loading.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_event.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<JobsBloc>(create: (_) => sl<JobsBloc>()),
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(const AuthCurrentUserRequested()),
        ),
      ],
      child: const _HomeView(),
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleLogout() async {
    context.read<AuthBloc>().add(AuthLogoutRequested());
  }

  Future<void> _openPostJob() async {
    final posted = await context.push<bool>(AppRoutes.postJob);
    if (!mounted || posted != true) return;

    _searchController.clear();
    context.read<JobsBloc>().add(const MyJobsFetched());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your job has been created.')),
    );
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
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withAlpha(20),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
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
                      Text(
                        l10n.appName,
                        style: textTheme.headlineMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _handleLogout,
                            icon: const Icon(Icons.logout_rounded),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              AppAssets.defaultUserProfile,
                              height: 40,
                              width: 40,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.notifications_none_rounded),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, authState) {
                      final userName = authState is AuthAuthenticated
                          ? authState.user.firstName
                          : '';
                      final roleLabel = authState is AuthAuthenticated
                          ? (authState.user.role == Role.businessOwner
                              ? 'Business Owner'
                              : 'Job Seeker')
                          : '';
                      final isVerified = authState is AuthAuthenticated
                          ? authState.user.isVerified
                          : false;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Hello, $userName 👋",
                                style: textTheme.headlineMedium,
                              ),
                              if (isVerified) ...[
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.verified_rounded,
                                  color: Colors.blue,
                                  size: 20,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            roleLabel,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.outline,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, authState) {
                      final isBusinessOwner = authState is AuthAuthenticated &&
                          authState.user.role == Role.businessOwner;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isBusinessOwner ? 'My Posted Jobs' : 'Explore opportunities',
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          if (isBusinessOwner)
                            TextButton.icon(
                              onPressed: _openPostJob,
                              icon: const Icon(Icons.add_business_rounded, size: 18),
                              label: const Text('Post a job'),
                              style: TextButton.styleFrom(
                                visualDensity: VisualDensity.compact,
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField.search(
                          hint: l10n.searchJobs,
                          controller: _searchController,
                          onChanged: (value) {},
                          onFieldSubmitted: (value) {},
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.filter_list_alt),
                        style: IconButton.styleFrom(
                          backgroundColor: colors.surfaceContainer,
                          iconSize: 26,
                          padding: const EdgeInsets.all(14),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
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
                  if (authState is AuthAuthenticated &&
                      authState.user.role == Role.jobSeeker) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.work_history_outlined,
                              size: 64,
                              color: colors.outline,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Public Jobs Feed Coming Soon!',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'We are currently expanding the job marketplace for job seekers.',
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

                  return BlocBuilder<JobsBloc, JobsState>(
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
                                onRetry: () => context.read<JobsBloc>().add(
                                      const MyJobsFetched(),
                                    ),
                              )
                            : CustomErrorWidget(
                                title: l10n.error,
                                message: state.failure.message,
                                onRetry: () => context.read<JobsBloc>().add(
                                      const MyJobsFetched(),
                                    ),
                              );
                      }

                      if (state is JobsLoaded) {
                        if (state.jobs.isEmpty) {
                          return Center(
                            child: Text(
                              'No jobs posted yet.',
                              style: textTheme.bodyMedium,
                            ),
                          );
                        }

                        return RefreshIndicator(
                          onRefresh: () async {
                            context.read<JobsBloc>().add(const MyJobsFetched());
                          },
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: state.jobs.length,
                            itemBuilder: (context, index) => _JobCard(
                              job: state.jobs[index],
                              onTap: () => _openApplication(
                                context,
                                state.jobs[index],
                              ),
                            ),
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

class _JobCard extends StatelessWidget {
  final JobEntity job;
  final VoidCallback onTap;

  const _JobCard({required this.job, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: palette.tagBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.work_outline_rounded, color: colors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job.title, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(job.businessName, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: palette.matchBackground,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        job.status.value.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: palette.matchForeground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Text(job.location, style: theme.textTheme.bodySmall),
                    Text(job.jobType.label, style: theme.textTheme.bodySmall),
                    Text(
                      job.salaryText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (job.skills.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Divider(color: colors.outlineVariant, height: 1),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: job.skills
                        .map(
                          (skill) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: palette.tagBackground,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              skill.name,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: palette.tagForeground,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
