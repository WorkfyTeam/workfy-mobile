import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/applications/presentation/pages/business_owner/owner_jobs_applications_view.dart';
import 'package:workbridge/features/applications/presentation/pages/job_seeker/seeker_applications_view.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/home/presentation/pages/widgets/app_navigation_bar.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  if (authState is AuthAuthenticated) {
                    if (authState.user.role == Role.businessOwner) {
                      return const OwnerJobsApplicationsView();
                    }
                    return const SeekerApplicationsView();
                  }
                  return const SeekerApplicationsView();
                },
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
    );
  }
}
