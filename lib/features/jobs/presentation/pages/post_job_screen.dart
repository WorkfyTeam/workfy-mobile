import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/complete_profile_details/domain/repositories/profile_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/injection_container.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _payMinController = TextEditingController();
  final _payMaxController = TextEditingController();
  final _descriptionController = TextEditingController();

  JobType _jobType = JobType.partTime;
  PayPeriod _payPeriod = PayPeriod.month;
  int _positionsCount = 1;
  final DateTime _startDate = DateTime.now();
  DateTime? _endDate;

  List<SkillEntity> _availableSkills = [];
  final List<SkillEntity> _selectedSkills = [];

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    final result = await sl<ProfileRepository>().getSkills();
    result.fold(
      (failure) {},
      (skills) {
        if (mounted) {
          setState(() {
            _availableSkills = skills;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _payMinController.dispose();
    _payMaxController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _publishJob() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedSkills.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least 1 skill')),
      );
      return;
    }

    final payMin = double.tryParse(_payMinController.text.trim()) ?? 0.0;
    final payMax = double.tryParse(_payMaxController.text.trim()) ?? payMin;

    if (payMax < payMin) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pay Max must be greater than or equal to Pay Min')),
      );
      return;
    }

    if (_endDate != null && _endDate!.isBefore(_startDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('End Date must be on or after Start Date')),
      );
      return;
    }

    final skillIds = _selectedSkills.map((s) => s.id).toList();

    context.read<JobsBloc>().add(
          JobCreateRequested(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
            location: _locationController.text.trim(),
            jobType: _jobType,
            payMin: payMin,
            payMax: payMax,
            payPeriod: _payPeriod,
            positionsCount: _positionsCount,
            startDate: _startDate,
            endDate: _endDate,
            skillIds: skillIds,
          ),
        );
  }

  void _showUnverifiedDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Account Verification Required'),
          content: const Text(
            'Your business account is not verified yet. To post jobs, please upload your verification documents.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.push(AppRoutes.completeProfileDetails);
              },
              child: const Text('Upload Documents'),
            ),
          ],
        );
      },
    );
  }

  void _showSkillPicker() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Select Required Skills',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: _availableSkills.length,
                  itemBuilder: (context, index) {
                    final skill = _availableSkills[index];
                    final isSelected = _selectedSkills.any((s) => s.id == skill.id);
                    return ListTile(
                      title: Text(skill.name),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: Colors.green,
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _selectedSkills.removeWhere((s) => s.id == skill.id);
                          } else {
                            _selectedSkills.add(skill);
                          }
                        });
                        Navigator.pop(sheetContext);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocListener<JobsBloc, JobsState>(
      listener: (context, state) {
        if (state is JobCreatedSuccess) {
          context.pop(true);
        } else if (state is JobsFailure) {
          if (state.failure is ServerFailure) {
            final serverFail = state.failure as ServerFailure;
            if (serverFail.statusCode == 403) {
              _showUnverifiedDialog();
              return;
            }
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.failure.message)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Post a job'), centerTitle: false),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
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
                          color: colors.surface.withValues(alpha: 0.8),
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
                              'Find your next great hire',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Share details and reach qualified candidates.',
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
                const SizedBox(height: 26),

                Text(
                  'Job details',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),

                // Job Title
                AppTextField(
                  label: 'Job title',
                  hint: 'e.g. Product Designer',
                  controller: _titleController,
                  isRequired: true,
                  textInputAction: TextInputAction.next,
                  validator: (val) {
                    if (val == null || val.trim().length < 3) {
                      return 'Job title must be at least 3 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Location
                AppTextField(
                  label: 'Location',
                  hint: 'e.g. Cairo or Remote',
                  controller: _locationController,
                  isRequired: true,
                  textInputAction: TextInputAction.next,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Location is required';
                    }
                    return null;
                  },
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
                const SizedBox(height: 16),

                // Employment Type Dropdown
                DropdownButtonFormField<JobType>(
                  initialValue: _jobType,
                  decoration: InputDecoration(
                    labelText: 'Employment type',
                    filled: true,
                    fillColor: colors.surfaceContainer,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  items: JobType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type.label),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _jobType = val);
                  },
                ),
                const SizedBox(height: 16),

                // Salary / Pay Min & Pay Max
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'Pay Min (EGP)',
                        hint: 'e.g. 5000',
                        controller: _payMinController,
                        keyboardType: TextInputType.number,
                        isRequired: true,
                        validator: (val) {
                          if (val == null || double.tryParse(val.trim()) == null) {
                            return 'Enter valid pay min';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        label: 'Pay Max (EGP)',
                        hint: 'e.g. 8000',
                        controller: _payMaxController,
                        keyboardType: TextInputType.number,
                        isRequired: true,
                        validator: (val) {
                          if (val == null || double.tryParse(val.trim()) == null) {
                            return 'Enter valid pay max';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Pay Period Dropdown
                DropdownButtonFormField<PayPeriod>(
                  initialValue: _payPeriod,
                  decoration: InputDecoration(
                    labelText: 'Pay Period',
                    filled: true,
                    fillColor: colors.surfaceContainer,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  items: PayPeriod.values.map((period) {
                    return DropdownMenuItem(
                      value: period,
                      child: Text(period.label),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _payPeriod = val);
                  },
                ),
                const SizedBox(height: 16),

                // Positions Count
                AppTextField(
                  label: 'Open Positions Count',
                  hint: '1',
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    final parsed = int.tryParse(val.trim());
                    if (parsed != null && parsed >= 1) {
                      _positionsCount = parsed;
                    }
                  },
                ),
                const SizedBox(height: 16),

                // About the role (Description)
                AppTextField(
                  label: 'About the role',
                  hint: 'Tell candidates what they will work on...',
                  controller: _descriptionController,
                  isRequired: true,
                  minLines: 4,
                  maxLines: 6,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Description is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Skills Selection
                Text(
                  'Required Skills *',
                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                if (_selectedSkills.isEmpty)
                  Text(
                    'No skills selected yet (minimum 1 required).',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selectedSkills.map((skill) {
                      return Chip(
                        label: Text(skill.name),
                        deleteIcon: const Icon(Icons.close, size: 18),
                        onDeleted: () {
                          setState(() {
                            _selectedSkills.removeWhere((s) => s.id == skill.id);
                          });
                        },
                      );
                    }).toList(),
                  ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _showSkillPicker,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add Skills'),
                ),
                const SizedBox(height: 24),

                BlocBuilder<JobsBloc, JobsState>(
                  builder: (context, state) {
                    final isLoading = state is JobsLoading;
                    return AppButton.primary(
                      text: 'Publish job',
                      isLoading: isLoading,
                      leadingIcon: const Icon(Icons.add_rounded),
                      onPressed: _publishJob,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
