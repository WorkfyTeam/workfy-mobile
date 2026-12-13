import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_choice_chip.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';

class CreateEditRepairScreen extends StatefulWidget {
  final RepairRequestEntity? existingRepair;
  const CreateEditRepairScreen({super.key, this.existingRepair});
  @override
  State<CreateEditRepairScreen> createState() => _CreateEditRepairScreenState();
}

class _CreateEditRepairScreenState extends State<CreateEditRepairScreen> {
  final _key = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existingRepair?.title);
  late final _description = TextEditingController(
    text: widget.existingRepair?.description,
  );
  late final _location = TextEditingController(
    text: widget.existingRepair?.location,
  );
  late final _min = TextEditingController(
    text: widget.existingRepair?.budgetMin.toStringAsFixed(0),
  );
  late final _max = TextEditingController(
    text: widget.existingRepair?.budgetMax.toStringAsFixed(0),
  );
  late final _phone = TextEditingController(
    text: widget.existingRepair?.contactPhone,
  );
  List<SkillEntity> _skills = const [];
  String? _skillId;
  bool get _editing => widget.existingRepair != null;
  @override
  void initState() {
    super.initState();
    _skillId = widget.existingRepair?.skillId;
    context.read<JobsBloc>().add(const JobSkillsFetched());
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _location, _min, _max, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_key.currentState!.validate() || _skillId == null) {
      setState(() {});
      return;
    }
    final min = double.parse(_min.text.trim());
    final max = double.parse(_max.text.trim());
    if (_editing) {
      context.read<RepairsBloc>().add(
        UpdateOrCancelRepairEvent(
          repairId: widget.existingRepair!.id,
          title: _title.text.trim(),
          description: _description.text.trim(),
          location: _location.text.trim(),
          skillId: _skillId,
          budgetMin: min,
          budgetMax: max,
          contactPhone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
        ),
      );
    } else {
      context.read<RepairsBloc>().add(
        CreateRepairEvent(
          title: _title.text.trim(),
          description: _description.text.trim(),
          location: _location.text.trim(),
          skillId: _skillId,
          budgetMin: min,
          budgetMax: max,
          contactPhone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => BlocListener<JobsBloc, JobsState>(
    listener: (_, state) {
      if (state is JobSkillsLoaded) setState(() => _skills = state.skills);
    },
    child: BlocConsumer<RepairsBloc, RepairsState>(
      listener: (context, state) {
        if (state is RepairCreatedSuccess || state is RepairUpdatedSuccess) {
          context.read<RepairsBloc>().add(const LoadMyRepairsEvent());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                _editing
                    ? 'Repair updated successfully'
                    : 'Repair posted successfully',
              ),
            ),
          );
          context.pop();
        }
        if (state is RepairsFailure) {
          final f = state.failure;
          if (f is ServerFailure && f.statusCode == 403) {
            showDialog(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Verification required'),
                content: const Text(
                  'Upload verification documents before posting a repair request.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      context.push(
                        '${AppRoutes.completeProfileDetails}?step=1',
                        extra: UserPath.jobSeeker,
                      );
                    },
                    child: const Text('Upload documents'),
                  ),
                ],
              ),
            );
          } else {
            showFailureBottomSheet(context, f);
          }
        }
      },
      builder: (context, state) {
        final busy = state is RepairsLoading;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              _editing ? 'Edit Repair Request' : 'Post a Repair Request',
            ),
          ),
          body: Form(
            key: _key,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                AppTextField(
                  label: 'Title',
                  controller: _title,
                  isRequired: true,
                  enabled: !busy,
                  maxLength: 120,
                  validator: (v) {
                    final n = v?.trim().length ?? 0;
                    return n < 3 || n > 120
                        ? 'Title must be 3-120 characters'
                        : null;
                  },
                ),
                const SizedBox(height: 16),
                Text('Skill *', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _skills
                      .map(
                        (s) => AppChoiceChip(
                          label: Text(s.name),
                          selected: _skillId == s.id,
                          enabled: !busy,
                          onSelected: (_) => setState(() => _skillId = s.id),
                        ),
                      )
                      .toList(),
                ),
                if (_skillId == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Text(
                      'Select one skill',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Description',
                  controller: _description,
                  isRequired: true,
                  maxLength: 2000,
                  minLines: 4,
                  maxLines: 6,
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) || (v!.trim().length > 2000)
                      ? 'Description is required and must be 2000 characters or fewer'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Location',
                  controller: _location,
                  isRequired: true,
                  validator: (v) =>
                      v?.trim().isEmpty ?? true ? 'Location is required' : null,
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'Budget min (EGP)',
                        controller: _min,
                        isRequired: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        ],
                        validator: (v) => _numberError(v, false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        label: 'Budget max (EGP)',
                        controller: _max,
                        isRequired: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        ],
                        validator: (v) => _numberError(v, true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Contact phone',
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  helperText: 'This stays hidden until a worker is accepted.',
                ),
                const SizedBox(height: 24),
                AppButton.primary(
                  text: _editing ? 'Save Changes' : 'Post Request',
                  isLoading: busy,
                  onPressed: busy ? null : _submit,
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
  String? _numberError(String? value, bool isMax) {
    final n = double.tryParse(value?.trim() ?? '');
    if (n == null || n < 0) return 'Enter a number 0 or greater';
    if (isMax) {
      final min = double.tryParse(_min.text.trim());
      if (min != null && n < min) return 'Must be greater than or equal to min';
    }
    return null;
  }
}
