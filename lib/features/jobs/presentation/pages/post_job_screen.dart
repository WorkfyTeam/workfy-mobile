import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/theme/theme_extension.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_choice_chip.dart';
import 'package:workbridge/core/widgets/app_dropdown_form_field.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/core/widgets/field_label.dart';
import 'package:workbridge/core/widgets/positions_stepper_field.dart';
import 'package:workbridge/core/widgets/section_title.dart';
import 'package:workbridge/core/widgets/skills_section.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/jobs/data/models/create_job_request.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/generated/l10n.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _payMinController = TextEditingController();
  final _payMaxController = TextEditingController();
  final _positionsController = TextEditingController(text: '1');
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();

  JobType _jobType = JobType.partTime;
  PayPeriod _payPeriod = PayPeriod.month;
  int _positionsCount = 1;
  DateTime _startDate = DateUtils.dateOnly(DateTime.now());
  DateTime? _endDate;

  List<SkillEntity> _availableSkills = const [];
  bool _isLoadingSkills = false;
  Failure? _skillsFailure;
  final Set<String> _selectedSkillIds = <String>{};

  @override
  void initState() {
    super.initState();
    _startDateController.text = CreateJobRequest.formatDate(_startDate);
    _fetchSkills();
  }

  void _fetchSkills() {
    context.read<JobsBloc>().add(const JobSkillsFetched());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _payMinController.dispose();
    _payMaxController.dispose();
    _positionsController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  void _goToDocumentUpload() {
    context.push(
      '${AppRoutes.completeProfileDetails}?step=1',
      extra: UserPath.jobSeeker,
    );
  }

  Future<void> _pickStartDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final firstDate = _startDate.isBefore(today) ? _startDate : today;
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: firstDate,
      lastDate: DateTime(today.year + 5, 12, 31),
    );
    if (picked == null || !mounted) return;
    final normalized = DateUtils.dateOnly(picked);
    setState(() {
      _startDate = normalized;
      _startDateController.text = CreateJobRequest.formatDate(normalized);
    });
  }

  Future<void> _pickEndDate() async {
    final initial = _endDate != null && !_endDate!.isBefore(_startDate)
        ? _endDate!
        : _startDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: _startDate,
      lastDate: DateTime(_startDate.year + 5, 12, 31),
    );
    if (picked == null || !mounted) return;
    final normalized = DateUtils.dateOnly(picked);
    setState(() {
      _endDate = normalized;
      _endDateController.text = CreateJobRequest.formatDate(normalized);
    });
  }

  void _clearEndDate() {
    setState(() {
      _endDate = null;
      _endDateController.clear();
    });
  }

  void _updatePositionsCount(int next) {
    final clamped = next < 1 ? 1 : next;
    setState(() {
      _positionsCount = clamped;
      _positionsController.text = clamped.toString();
      _positionsController.selection = TextSelection.collapsed(
        offset: _positionsController.text.length,
      );
    });
  }

  void _submitJob() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final payMin = double.parse(_payMinController.text.trim());
    final payMax = double.parse(_payMaxController.text.trim());
    final positions =
        int.tryParse(_positionsController.text.trim()) ?? _positionsCount;

    context.read<JobsBloc>().add(
      JobCreateRequested(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        location: _locationController.text.trim(),
        jobType: _jobType,
        payMin: payMin,
        payMax: payMax,
        payPeriod: _payPeriod,
        positionsCount: positions,
        startDate: _startDate,
        endDate: _endDate,
        skillIds: _selectedSkillIds.toList(),
      ),
    );
  }

  void _showUnverifiedDialog() {
    final l10n = S.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.verificationRequiredTitle),
          content: Text(l10n.verificationRequiredDialogMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _goToDocumentUpload();
              },
              child: Text(l10n.uploadDocumentsAction),
            ),
          ],
        );
      },
    );
  }

  String _jobTypeLabel(JobType type, S l10n) => type.label(l10n);
  String _payPeriodLabel(PayPeriod period, S l10n) => period.label(l10n);

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocConsumer<JobsBloc, JobsState>(
      listener: (context, state) {
        if (state is JobSkillsLoading) {
          setState(() {
            _isLoadingSkills = true;
            _skillsFailure = null;
          });
        } else if (state is JobSkillsLoaded) {
          setState(() {
            _isLoadingSkills = false;
            _skillsFailure = null;
            _availableSkills = state.skills;
          });
        } else if (state is JobSkillsFailure) {
          setState(() {
            _isLoadingSkills = false;
            _skillsFailure = state.failure;
          });
        } else if (state is JobCreatedSuccess) {
          context.read<JobsBloc>().add(const MyJobsFetched());
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.jobPostedSuccess)));
          context.pop();
        } else if (state is JobsFailure) {
          final failure = state.failure;
          if (failure is ServerFailure && failure.statusCode == 403) {
            _showUnverifiedDialog();
            return;
          }
          showFailureBottomSheet(context, failure);
        }
      },
      builder: (context, state) {
        final isSubmitting = state is JobsLoading;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.postAJob), centerTitle: false),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Verification Status Banner
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, authState) {
                        if (authState is AuthAuthenticated &&
                            !authState.user.isVerified) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _VerificationWarningBanner(
                              title: l10n.verificationRequiredTitle,
                              message: l10n.verificationRequiredBannerMessage,
                              actionLabel: l10n.uploadDocumentsAction,
                              onPressed: isSubmitting
                                  ? null
                                  : _goToDocumentUpload,
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),

                    // Hero Header Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: colors.surface.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.person_search_rounded,
                              color: colors.primary,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.findYourNextGreatHire,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.shareDetailsAndReachCandidates,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onPrimaryContainer,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 2. Basic Info Section
                    SectionTitle(title: l10n.basicInfoSection),
                    const SizedBox(height: 14),

                    AppTextField(
                      label: l10n.jobTitle,
                      hint: l10n.jobTitleHint,
                      controller: _titleController,
                      isRequired: true,
                      enabled: !isSubmitting,
                      textInputAction: TextInputAction.next,
                      validator: (val) {
                        if (val == null || val.trim().length < 3) {
                          return l10n.jobTitleMinLengthError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    FieldLabel(label: l10n.jobTypeLabel, isRequired: true),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: JobType.values.map((type) {
                        final isSelected = _jobType == type;
                        return AppChoiceChip(
                          label: Text(_jobTypeLabel(type, l10n)),
                          selected: isSelected,
                          enabled: !isSubmitting,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _jobType = type);
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: l10n.jobDescription,
                      hint: l10n.jobDescriptionHint,
                      controller: _descriptionController,
                      isRequired: true,
                      enabled: !isSubmitting,
                      minLines: 4,
                      maxLines: 6,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return l10n.jobDescriptionRequiredError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: l10n.locationLabel,
                      hint: l10n.locationHint,
                      controller: _locationController,
                      isRequired: true,
                      enabled: !isSubmitting,
                      textInputAction: TextInputAction.next,
                      prefixIcon: const Icon(Icons.location_on_outlined),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return l10n.locationRequiredError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // 3. Required Skills Section
                    FieldLabel(
                      label: l10n.requiredSkillsSection,
                      isRequired: true,
                    ),
                    const SizedBox(height: 10),
                    SkillsSection(
                      availableSkills: _availableSkills,
                      selectedSkillIds: _selectedSkillIds,
                      isLoading: _isLoadingSkills,
                      failure: _skillsFailure,
                      enabled: !isSubmitting,
                      onRetry: _fetchSkills,
                      onChanged: (updated) {
                        setState(() {
                          _selectedSkillIds.clear();
                          _selectedSkillIds.addAll(updated);
                        });
                      },
                      validator: (_) {
                        if (_selectedSkillIds.isEmpty) {
                          return l10n.selectAtLeastOneSkill;
                        }
                        return null;
                      },
                      defaultErrorMessage: l10n.skillsLoadFailed,
                      noSkillsMessage: l10n.noSkillsAvailable,
                      retryLabel: l10n.retry,
                    ),
                    const SizedBox(height: 24),

                    // 4. Compensation & Positions Section
                    SectionTitle(title: l10n.compensationAndPositionsSection),
                    const SizedBox(height: 14),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppTextField(
                            label: l10n.payMinLabel,
                            hint: l10n.payMinHint,
                            controller: _payMinController,
                            isRequired: true,
                            enabled: !isSubmitting,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return l10n.errorFieldIsEmpty;
                              }
                              final parsed = double.tryParse(val.trim());
                              if (parsed == null) {
                                return l10n.enterValidNumberError;
                              }
                              if (parsed < 0) {
                                return l10n.payNonNegativeError;
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppTextField(
                            label: l10n.payMaxLabel,
                            hint: l10n.payMaxHint,
                            controller: _payMaxController,
                            isRequired: true,
                            enabled: !isSubmitting,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return l10n.errorFieldIsEmpty;
                              }
                              final parsed = double.tryParse(val.trim());
                              if (parsed == null) {
                                return l10n.enterValidNumberError;
                              }
                              if (parsed < 0) {
                                return l10n.payNonNegativeError;
                              }
                              final minVal = double.tryParse(
                                _payMinController.text.trim(),
                              );
                              if (minVal != null && parsed < minVal) {
                                return l10n.payMaxLessThanMinError;
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    FieldLabel(label: l10n.payPeriodLabel, isRequired: true),
                    const SizedBox(height: 8),
                    AppDropdownFormField<PayPeriod>(
                      initialValue: _payPeriod,
                      enabled: !isSubmitting,
                      items: PayPeriod.values.map((period) {
                        return DropdownMenuItem<PayPeriod>(
                          value: period,
                          child: Text(_payPeriodLabel(period, l10n)),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _payPeriod = val);
                        }
                      },
                    ),
                    const SizedBox(height: 16),

                    FieldLabel(
                      label: l10n.positionsCountLabel,
                      isRequired: true,
                    ),
                    const SizedBox(height: 8),
                    PositionsStepperField(
                      controller: _positionsController,
                      positionsCount: _positionsCount,
                      enabled: !isSubmitting,
                      onDecrement: () =>
                          _updatePositionsCount(_positionsCount - 1),
                      onIncrement: () =>
                          _updatePositionsCount(_positionsCount + 1),
                      onChanged: (val) {
                        final parsed = int.tryParse(val.trim());
                        if (parsed != null) {
                          setState(() => _positionsCount = parsed);
                        }
                      },
                      validator: (val) {
                        final parsed = int.tryParse((val ?? '').trim());
                        if (parsed == null || parsed < 1) {
                          return l10n.positionsCountMinError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // 5. Schedule Section
                    SectionTitle(title: l10n.scheduleSection),
                    const SizedBox(height: 14),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppTextField(
                            label: l10n.startDateLabel,
                            controller: _startDateController,
                            isRequired: true,
                            readOnly: true,
                            enabled: !isSubmitting,
                            prefixIcon: const Icon(
                              Icons.calendar_today_outlined,
                            ),
                            onTap: isSubmitting ? null : _pickStartDate,
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return l10n.errorFieldIsEmpty;
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppTextField(
                            label: l10n.endDateLabel,
                            hint: l10n.selectDateHint,
                            controller: _endDateController,
                            readOnly: true,
                            enabled: !isSubmitting,
                            prefixIcon: const Icon(Icons.event_outlined),
                            suffixIcon: _endDate != null && !isSubmitting
                                ? IconButton(
                                    icon: const Icon(Icons.close_rounded),
                                    tooltip: l10n.clearEndDateTooltip,
                                    onPressed: _clearEndDate,
                                  )
                                : null,
                            onTap: isSubmitting ? null : _pickEndDate,
                            validator: (_) {
                              if (_endDate != null &&
                                  DateUtils.dateOnly(
                                    _endDate!,
                                  ).isBefore(DateUtils.dateOnly(_startDate))) {
                                return l10n.endDateBeforeStartError;
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // 6. Submit CTA
                    AppButton.primary(
                      text: l10n.postJob,
                      isLoading: isSubmitting,
                      leadingIcon: const Icon(Icons.publish_rounded),
                      onPressed: isSubmitting ? null : _submitJob,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _VerificationWarningBanner extends StatelessWidget {
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback? onPressed;

  const _VerificationWarningBanner({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<WorkBridgeThemeExtension>()!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.warningBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.warningBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: palette.warningForeground,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: palette.warningForeground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(
              color: palette.warningForeground,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(
              Icons.upload_file_rounded,
              size: 18,
              color: palette.warningForeground,
            ),
            label: Text(
              actionLabel,
              style: TextStyle(
                color: palette.warningForeground,
                fontWeight: FontWeight.w700,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: palette.warningBorder),
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
