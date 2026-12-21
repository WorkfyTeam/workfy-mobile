import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/utils/app_assets.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/home/presentation/pages/home_screen.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/home_filter_chips.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onPostJob;
  final HomeFeedFilter selectedFilter;
  final ValueChanged<HomeFeedFilter> onFilterChanged;
  final bool showMyJobsOnly;
  final ValueChanged<bool> onMyJobsToggled;

  const HomeHeader({
    super.key,
    required this.onPostJob,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.showMyJobsOnly,
    required this.onMyJobsToggled,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.profile),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        AppAssets.defaultUserProfile,
                        height: 40,
                        width: 40,
                      ),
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
                        ? l10n.businessOwner
                        : (authState.user.role == Role.jobSeeker
                              ? l10n.jobSeeker
                              : l10n.user))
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
                        '👋 ${l10n.hello}, $userName',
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
              final isBusinessOwner =
                  authState is AuthAuthenticated &&
                  authState.user.role == Role.businessOwner;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        showMyJobsOnly
                            ? l10n.myPostedJobs
                            : l10n.exploreOpportunities,
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (isBusinessOwner)
                        TextButton.icon(
                          onPressed: onPostJob,
                          icon: const Icon(
                            Icons.add_business_rounded,
                            size: 18,
                          ),
                          label: Text(l10n.postAJob),
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  HomeFilterChips(
                    selectedFilter: selectedFilter,
                    onFilterChanged: onFilterChanged,
                    isBusinessOwner: isBusinessOwner,
                    showMyJobsOnly: showMyJobsOnly,
                    onMyJobsToggled: onMyJobsToggled,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
