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

class SeekerApplicationDetailsScreen extends StatefulWidget {
  final ApplicationEntity application;

  const SeekerApplicationDetailsScreen({super.key, required this.application});

  @override
  State<SeekerApplicationDetailsScreen> createState() =>
      _SeekerApplicationDetailsScreenState();
}

class _SeekerApplicationDetailsScreenState
    extends State<SeekerApplicationDetailsScreen> {
  late ApplicationEntity _application;

  @override
  void initState() {
    super.initState();
    _application = widget.application;
  }

  void _onContactBusiness() {
    final email = _application.contactEmail;
    if (email != null && email.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: email));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Copied contact email ($email) to clipboard')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No contact email available')),
      );
    }
  }

  Future<void> _onWithdrawPressed() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Withdraw Application?'),
        content: const Text(
          'Are you sure you want to withdraw your application for this position? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<ApplicationsBloc>().add(
        WithdrawApplicationEvent(_application.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final l10n = S.of(context);

    final appliedDateFormatted =
        '${_application.appliedAt.day}/${_application.appliedAt.month}/${_application.appliedAt.year}';
    final decidedDateFormatted = _application.decidedAt != null
        ? '${_application.decidedAt!.day}/${_application.decidedAt!.month}/${_application.decidedAt!.year}'
        : null;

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
          } else {
            setState(() {
              _application = _application.copyWith(
                status: ApplicationStatus.withdrawn,
                decidedAt: DateTime.now(),
              );
            });
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Application Details')),
        bottomNavigationBar: _application.status == ApplicationStatus.applied
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: AppButton.secondary(
                    text: 'Withdraw Application',
                    borderColor: Colors.red,
                    textColor: Colors.red,
                    onPressed: _onWithdrawPressed,
                  ),
                ),
              )
            : null,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header card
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
                            child: Text(
                              _application.jobTitle ?? 'Job Position',
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ApplicationStatusBadge(status: _application.status),
                        ],
                      ),
                      if (_application.businessName != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          _application.businessName!,
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          if (_application.jobLocation != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 16,
                                  color: colors.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _application.jobLocation!,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.outline,
                                  ),
                                ),
                              ],
                            ),
                          if (_application.jobType != null)
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.work_outline_rounded,
                                  size: 16,
                                  color: colors.outline,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _application.jobType!.label(l10n),
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colors.outline,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                      if (_application.salaryText(l10n).isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(
                          _application.salaryText(l10n),
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Status Timeline Section
              Text(
                'Application Timeline',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Colors.green,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Applied',
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Submitted on $appliedDateFormatted',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.outline,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      if (decidedDateFormatted != null) ...[
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Icon(
                              _application.status == ApplicationStatus.accepted
                                  ? Icons.task_alt_rounded
                                  : (_application.status ==
                                            ApplicationStatus.rejected
                                        ? Icons.cancel_outlined
                                        : Icons.info_outline_rounded),
                              color:
                                  _application.status ==
                                      ApplicationStatus.accepted
                                  ? Colors.green
                                  : (_application.status ==
                                            ApplicationStatus.rejected
                                        ? Colors.red
                                        : colors.outline),
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Decision: ${_application.status.value.toUpperCase()}',
                                  style: textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Updated on $decidedDateFormatted',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.outline,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Description Section
              if (_application.jobDescription != null &&
                  _application.jobDescription!.isNotEmpty) ...[
                Text(
                  'Job Description',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _application.jobDescription!,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Contact Action
              AppButton.secondary(
                text: 'Contact Business',
                leadingIcon: const Icon(Icons.email_outlined),
                onPressed: _onContactBusiness,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
