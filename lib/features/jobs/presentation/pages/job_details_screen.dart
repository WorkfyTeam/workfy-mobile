import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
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
  final _coverLetterController = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _coverLetterController.dispose();
    super.dispose();
  }

  void _submitApplication() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ApplicationsBloc>().add(ApplyToJobEvent(widget.job.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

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
                ? _SuccessView(jobTitle: widget.job.title)
                : Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: colors.outlineVariant),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: palette.tagBackground,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Icon(
                                      Icons.work_outline_rounded,
                                      color: colors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.job.title,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${widget.job.businessName} • ${widget.job.location}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: colors.onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Divider(height: 1),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _DetailChip(
                                    icon: Icons.payments_outlined,
                                    label: widget.job.salaryText(l10n),
                                  ),
                                  _DetailChip(
                                    icon: Icons.access_time_rounded,
                                    label: widget.job.jobType.label(l10n),
                                  ),
                                  _DetailChip(
                                    icon: Icons.verified_rounded,
                                    label: widget.job.status.value
                                        .toUpperCase(),
                                  ),
                                ],
                              ),
                              if (widget.job.skills.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: widget.job.skills.map((skill) {
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: palette.tagBackground,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        skill.name,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                              color: colors.primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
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

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DetailChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: palette.tagBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colors.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  final String jobTitle;

  const _SuccessView({required this.jobTitle});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: palette.successBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 46,
                color: palette.successForeground,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.youAreAllSet,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.yourApplicationForJobRecorded(jobTitle),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            AppButton.primary(
              text: l10n.backToHome,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
