import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/widgets/confirm_action_dialog.dart';
import 'package:workbridge/features/applications/presentation/widgets/business_owner/applicant_profile_header_card.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';

class ApplicantDetailsScreen extends StatefulWidget {
  final ApplicationEntity application;

  const ApplicantDetailsScreen({super.key, required this.application});

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen> {
  late ApplicationEntity _application;

  @override
  void initState() {
    super.initState();
    _application = widget.application;
  }

  void _onEmailApplicant() {
    final l10n = S.of(context);
    final email = _application.applicantEmail;
    if (email != null && email.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: email));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.copiedEmailToClipboard(email))),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noEmailAvailable)));
    }
  }

  Future<void> _onStatusAction(ApplicationStatus targetStatus) async {
    final l10n = S.of(context);
    final isAccept = targetStatus == ApplicationStatus.accepted;
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: isAccept
          ? l10n.acceptApplicantConfirmTitle
          : l10n.rejectApplicantConfirmTitle,
      message: isAccept
          ? l10n.acceptApplicantConfirmMessage
          : l10n.rejectApplicantConfirmMessage,
      confirmLabel: isAccept ? l10n.accept : l10n.reject,
      isDestructive: !isAccept,
    );

    if (confirmed && mounted) {
      context.read<ApplicationsBloc>().add(
        UpdateApplicationStatusEvent(
          applicationId: _application.id,
          status: targetStatus,
        ),
      );
    }
  }

  String _formatDayOfWeek(int day, S l10n) {
    return switch (day) {
      0 => l10n.sunday,
      1 => l10n.monday,
      2 => l10n.tuesday,
      3 => l10n.wednesday,
      4 => l10n.thursday,
      5 => l10n.friday,
      6 => l10n.saturday,
      _ => l10n.dayNumber(day),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final isPendingDecision = _application.status == ApplicationStatus.applied;

    return BlocListener<ApplicationsBloc, ApplicationsState>(
      listener: (context, state) {
        if (state is ApplicationActionSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
          if (state.updatedApplication != null) {
            setState(() {
              _application = state.updatedApplication!;
            });
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.applicantProfile)),
        bottomNavigationBar: isPendingDecision
            ? Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: colors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: colors.shadow.withAlpha(20),
                      blurRadius: 8,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              _onStatusAction(ApplicationStatus.rejected),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(l10n.reject),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          text: l10n.accept,
                          backgroundColor: Colors.green,
                          onPressed: () =>
                              _onStatusAction(ApplicationStatus.accepted),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : null,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ApplicantProfileHeaderCard(application: _application),
              const SizedBox(height: 20),

              // Bio Section
              if (_application.applicantBio != null &&
                  _application.applicantBio!.isNotEmpty) ...[
                Text(
                  l10n.bio,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _application.applicantBio!,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // Job Preferences Section
              if (_application.applicantJobPreferences.isNotEmpty) ...[
                Text(
                  l10n.jobPreferencesSkills,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _application.applicantJobPreferences.map((pref) {
                    return Chip(
                      label: Text(pref.label(l10n)),
                      backgroundColor: colors.surfaceContainer,
                      visualDensity: VisualDensity.compact,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
              ],

              // Skills Section
              if (_application.applicantSkills.isNotEmpty) ...[
                Text(
                  l10n.skills,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _application.applicantSkills.map((skill) {
                    return Chip(
                      label: Text(skill.name),
                      backgroundColor: colors.primaryContainer.withAlpha(100),
                      labelStyle: TextStyle(
                        color: colors.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                      visualDensity: VisualDensity.compact,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
              ],

              // Availability Schedule Section
              if (_application.applicantAvailability.isNotEmpty) ...[
                Text(
                  l10n.availabilitySchedule,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: colors.outlineVariant.withAlpha(100),
                    ),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _application.applicantAvailability.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      color: colors.outlineVariant.withAlpha(60),
                    ),
                    itemBuilder: (context, index) {
                      final item = _application.applicantAvailability[index];
                      return ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.schedule_rounded,
                          size: 20,
                          color: colors.primary,
                        ),
                        title: Text(
                          _formatDayOfWeek(item.dayOfWeek, l10n),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: Text(
                          '${item.startTime} - ${item.endTime}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Contact Button
              AppButton.secondary(
                text: l10n.contactCandidate,
                leadingIcon: const Icon(Icons.email_outlined),
                onPressed: _onEmailApplicant,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
