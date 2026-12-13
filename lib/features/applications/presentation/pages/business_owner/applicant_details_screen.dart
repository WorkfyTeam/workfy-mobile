import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';
import 'package:workbridge/features/applications/presentation/widgets/application_status_badge.dart';

class ApplicantDetailsScreen extends StatefulWidget {
  final ApplicationEntity application;

  const ApplicantDetailsScreen({super.key, required this.application});

  @override
  State<ApplicantDetailsScreen> createState() => _ApplicantDetailsScreenState();
}

class _ApplicantDetailsScreenState extends State<ApplicantDetailsScreen> {
  late ApplicationEntity _application;

  static const List<String> _weekdays = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  @override
  void initState() {
    super.initState();
    _application = widget.application;
  }

  void _onEmailApplicant() {
    final email = _application.applicantEmail;
    if (email != null && email.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: email));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Copied candidate email ($email) to clipboard')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No email address available for applicant'),
        ),
      );
    }
  }

  Future<void> _onStatusAction(ApplicationStatus targetStatus) async {
    final isAccept = targetStatus == ApplicationStatus.accepted;
    final actionTitle = isAccept ? 'Accept Applicant?' : 'Reject Applicant?';
    final actionMessage = isAccept
        ? 'Are you sure you want to accept this candidate for the position?'
        : 'Are you sure you want to reject this candidate application?';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(actionTitle),
        content: Text(actionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: isAccept ? Colors.green : Colors.red,
            ),
            child: Text(isAccept ? 'Accept' : 'Reject'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<ApplicationsBloc>().add(
        UpdateApplicationStatusEvent(
          applicationId: _application.id,
          status: targetStatus,
        ),
      );
    }
  }

  String _formatDayOfWeek(int day) {
    if (day >= 0 && day < _weekdays.length) {
      return _weekdays[day];
    }
    return 'Day $day';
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
        appBar: AppBar(title: const Text('Applicant Profile')),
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
                          child: const Text('Reject'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          text: 'Accept',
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
              // Profile Header Card
              Card(
                elevation: 0,
                color: colors.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: colors.primaryContainer,
                                  child: Text(
                                    _application
                                                .applicantFirstName
                                                ?.isNotEmpty ==
                                            true
                                        ? _application.applicantFirstName![0]
                                              .toUpperCase()
                                        : 'A',
                                    style: textTheme.titleLarge?.copyWith(
                                      color: colors.onPrimaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              _application.applicantFullName,
                                              style: textTheme.titleMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (_application
                                              .applicantIsVerified) ...[
                                            const SizedBox(width: 6),
                                            const Icon(
                                              Icons.verified_rounded,
                                              color: Colors.blue,
                                              size: 18,
                                            ),
                                          ],
                                        ],
                                      ),
                                      if (_application.applicantEmail != null)
                                        Text(
                                          _application.applicantEmail!,
                                          style: textTheme.bodySmall?.copyWith(
                                            color: colors.outline,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ApplicationStatusBadge(status: _application.status),
                        ],
                      ),
                      if (_application.applicantLocation != null &&
                          _application.applicantLocation!.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: colors.outline,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _application.applicantLocation!,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.outline,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Bio Section
              if (_application.applicantBio != null &&
                  _application.applicantBio!.isNotEmpty) ...[
                Text(
                  'Bio',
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
                  'Job Preferences',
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
                  'Skills',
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
                  'Availability Schedule',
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
                          _formatDayOfWeek(item.dayOfWeek),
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
                text: 'Contact Candidate (Email)',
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
