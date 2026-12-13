import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/presentation/widgets/apply_job_success_view.dart';
import 'package:workbridge/features/jobs/presentation/widgets/job_summary_card.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/injection_container.dart';

class ApplyToJobScreen extends StatelessWidget {
  final JobEntity job;

  const ApplyToJobScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final authState = context.read<AuthBloc>().state;
    final isBusinessOwner =
        authState is AuthAuthenticated &&
        authState.user.role == Role.businessOwner;

    if (isBusinessOwner) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.jobDetails)),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                job.title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '${job.businessName} • ${job.location}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.jobDescription,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                job.description.isNotEmpty
                    ? job.description
                    : l10n.noAvailableDescriptionForJob,
              ),
              const SizedBox(height: 32),
              AppButton.primary(
                text: l10n.viewApplicants(job.applicationsCount),
                onPressed: () =>
                    context.push(AppRoutes.jobApplicants, extra: job),
              ),
            ],
          ),
        ),
      );
    }

    return BlocProvider<ApplicationsBloc>(
      create: (_) => sl<ApplicationsBloc>(),
      child: _ApplyToJobView(job: job),
    );
  }
}

class _ApplyToJobView extends StatefulWidget {
  final JobEntity job;

  const _ApplyToJobView({required this.job});

  @override
  State<_ApplyToJobView> createState() => _ApplyToJobViewState();
}

class _ApplyToJobViewState extends State<_ApplyToJobView> {
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  void _submitApplication() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ApplicationsBloc>().add(ApplyToJobEvent(widget.job.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocConsumer<ApplicationsBloc, ApplicationsState>(
      listener: (context, state) {
        if (state is ApplicationActionSuccess) {
          setState(() => _submitted = true);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is ApplicationsFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ApplicationsLoading;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              _submitted ? l10n.applicationSent : l10n.jobDetailsAndApply,
            ),
            centerTitle: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                tooltip: l10n.chatPrototype,
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: _submitted
                ? ApplyJobSuccessView(jobTitle: widget.job.title)
                : Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                      children: [
                        JobSummaryCard(job: widget.job),
                        const SizedBox(height: 24),
                        Text(
                          l10n.aboutTheJob,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.job.description.isNotEmpty
                              ? widget.job.description
                              : l10n.noAvailableDescriptionForJob,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          l10n.applyForPosition,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 24),
                        isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : AppButton.primary(
                                text: l10n.sendApplication,
                                leadingIcon: const Icon(Icons.send_rounded),
                                onPressed: _submitApplication,
                              ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
