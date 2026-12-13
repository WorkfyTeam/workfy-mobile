import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_choice_chip.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/confirm_action_dialog.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/core/widgets/field_label.dart';
import 'package:workbridge/core/widgets/section_title.dart';
import 'package:workbridge/core/widgets/skills_section.dart';
import 'package:workbridge/core/widgets/verification_warning_banner.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_state.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/jobs/data/models/create_job_request.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/jobs/presentation/widgets/post_job_compensation_section.dart';
import 'package:workbridge/features/jobs/presentation/widgets/post_job_hero_card.dart';
import 'package:workbridge/features/jobs/presentation/widgets/post_job_schedule_section.dart';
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

    final payMin = double.tryParse(_payMinController.text.trim());
    final payMax = double.tryParse(_payMaxController.text.trim());
    if (payMin == null || payMax == null) return;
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

  Future<void> _showUnverifiedDialog() async {
    final l10n = S.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: l10n.verificationRequiredTitle,
      message: l10n.verificationRequiredDialogMessage,
      confirmLabel: l10n.uploadDocumentsAction,
    );
    if (confirmed && mounted) {
      _goToDocumentUpload();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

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
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, authState) {
                        if (authState is AuthAuthenticated &&
                            !authState.user.isVerified) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: VerificationWarningBanner(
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
                    const PostJobHeroCard(),
                    const SizedBox(height: 24),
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
                        return AppChoiceChip(
                          label: Text(type.label(l10n)),
                          selected: _jobType == type,
                          enabled: !isSubmitting,
                          onSelected: (selected) {
                            if (selected) setState(() => _jobType = type);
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
                          _selectedSkillIds
                            ..clear()
                            ..addAll(updated);
                        });
                      },
                      validator: (_) => _selectedSkillIds.isEmpty
                          ? l10n.selectAtLeastOneSkill
                          : null,
                      defaultErrorMessage: l10n.skillsLoadFailed,
                      noSkillsMessage: l10n.noSkillsAvailable,
                      retryLabel: l10n.retry,
                    ),
                    const SizedBox(height: 24),
                    PostJobCompensationSection(
                      payMinController: _payMinController,
                      payMaxController: _payMaxController,
                      positionsController: _positionsController,
                      payPeriod: _payPeriod,
                      positionsCount: _positionsCount,
                      isSubmitting: isSubmitting,
                      onPayPeriodChanged: (val) =>
                          setState(() => _payPeriod = val),
                      onUpdatePositionsCount: _updatePositionsCount,
                      onPositionsTextChanged: (val) =>
                          setState(() => _positionsCount = val),
                    ),
                    const SizedBox(height: 24),
                    PostJobScheduleSection(
                      startDateController: _startDateController,
                      endDateController: _endDateController,
                      startDate: _startDate,
                      endDate: _endDate,
                      isSubmitting: isSubmitting,
                      onPickStartDate: _pickStartDate,
                      onPickEndDate: _pickEndDate,
                      onClearEndDate: _clearEndDate,
                    ),
                    const SizedBox(height: 28),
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
