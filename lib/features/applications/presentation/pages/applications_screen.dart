import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/app_navigation_bar.dart';
import 'package:workbridge/features/applications/presentation/pages/business_owner/owner_jobs_applications_view.dart';
import 'package:workbridge/features/applications/presentation/pages/job_seeker/seeker_applications_view.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/repairs/presentation/widgets/homeowner/homeowner_home_view.dart';
import 'package:workbridge/features/repairs/presentation/widgets/seeker/seeker_repair_applications_tab.dart';
import 'package:workbridge/generated/l10n.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 60.0),
              child: Positioned.fill(
                child: BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, authState) {
                    if (authState is AuthAuthenticated) {
                      if (authState.user.role == Role.businessOwner) {
                        return const OwnerJobsApplicationsView();
                      }
                      if (authState.user.role == Role.homeowner) {
                        return const HomeownerHomeView();
                      }
                    }

                    // Dual tabs for JobSeeker / worker
                    return DefaultTabController(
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
                                  Tab(text: l10n.jobApplications),
                                  Tab(text: l10n.repairApplications),
                                ],
                              ),
                            ),
                          ),
                          const Expanded(
                            child: TabBarView(
                              children: [
                                SeekerApplicationsView(),
                                SeekerRepairApplicationsTab(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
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
    );
  }
}
