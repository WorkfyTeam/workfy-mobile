import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_phone_input_field.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/core/widgets/failure_bottom_sheet.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/auth/presentation/pages/signup/steps/choose_path_step.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';
import 'package:workbridge/generated/l10n.dart';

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
  late final _countryCode = TextEditingController(
    text: _parseContactPhone(widget.existingRepair?.contactPhone).$1,
  );
  late final _phone = TextEditingController(
    text: _parseContactPhone(widget.existingRepair?.contactPhone).$2,
  );

  static (String, String) _parseContactPhone(String? raw) {
    if (raw == null || raw.trim().isEmpty) return ('+20', '');
    final trimmed = raw.trim();
    final match = RegExp(r'^(\+\d{1,4})\s*(.*)$').firstMatch(trimmed);
    if (match != null) {
      return (match.group(1)!, match.group(2)!);
    }
    return ('+20', trimmed);
  }

  String? get _fullContactPhone {
    final phoneText = _phone.text.trim();
    if (phoneText.isEmpty) return null;
    var codeText = _countryCode.text.trim();
    if (codeText.isEmpty) {
      codeText = '+20';
    } else if (!codeText.startsWith('+')) {
      codeText = '+$codeText';
    }
    return '$codeText$phoneText';
  }

  final _skillSearch = TextEditingController();
  List<SkillEntity> _skills = const [];
  final List<SkillEntity> _selectedSkills = [];
  bool _showSkillOptions = false;
  bool _skillSelectionError = false;
  static const _maxSkills = 10;

  String? get _skillId {
    if (_selectedSkills.isEmpty) return null;
    final skill = _selectedSkills.first;
    if (skill.id.startsWith('custom:')) {
      final match = _skills.where(
        (s) => s.name.toLowerCase() == skill.name.toLowerCase(),
      );
      if (match.isNotEmpty) {
        return match.first.id;
      }
      return null;
    }
    return skill.id;
  }

  bool get _editing => widget.existingRepair != null;
  @override
  void initState() {
    super.initState();
    context.read<JobsBloc>().add(const JobSkillsFetched());
  }

  @override
  void dispose() {
    for (final c in [
      _title,
      _description,
      _location,
      _min,
      _max,
      _countryCode,
      _phone,
      _skillSearch,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (_selectedSkills.isEmpty && _skillSearch.text.trim().isNotEmpty) {
      _addTypedSkill();
    }

    final sId = _skillId;
    if (!_key.currentState!.validate() || sId == null || sId.isEmpty) {
      setState(() => _skillSelectionError = sId == null || sId.isEmpty);
      if (sId == null || sId.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a valid skill from the list.'),
          ),
        );
      }
      return;
    }

    final min = double.tryParse(_min.text.trim());
    final max = double.tryParse(_max.text.trim());
    if (min == null || max == null) return;

    if (_editing) {
      context.read<RepairsBloc>().add(
        UpdateOrCancelRepairEvent(
          repairId: widget.existingRepair!.id,
          title: _title.text.trim(),
          description: _description.text.trim(),
          location: _location.text.trim(),
          skillId: sId,
          budgetMin: min,
          budgetMax: max,
          contactPhone: _fullContactPhone,
        ),
      );
    } else {
      context.read<RepairsBloc>().add(
        CreateRepairEvent(
          title: _title.text.trim(),
          description: _description.text.trim(),
          location: _location.text.trim(),
          skillId: sId,
          budgetMin: min,
          budgetMax: max,
          contactPhone: _fullContactPhone,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return BlocListener<JobsBloc, JobsState>(
      listener: (_, state) {
        if (state is JobSkillsLoaded) {
          setState(() {
            _skills = state.skills;
            final id = widget.existingRepair?.skillId;
            final existing = _skills.where((skill) => skill.id == id);
            if (existing.isNotEmpty && _selectedSkills.isEmpty) {
              _selectedSkills.add(existing.first);
            }
          });
        }
      },
      child: BlocConsumer<RepairsBloc, RepairsState>(
        listener: (context, state) {
          if (state is RepairCreatedSuccess || state is RepairUpdatedSuccess) {
            context.read<RepairsBloc>().add(const LoadMyRepairsEvent());
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  _editing
                      ? l10n.repairUpdatedSuccess
                      : l10n.repairPostedSuccess,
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
                  title: Text(l10n.verificationRequiredRepair),
                  content: Text(l10n.verificationRequiredRepairMessage),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(l10n.cancel),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        context.push(
                          '${AppRoutes.completeProfileDetails}?step=1',
                          extra: UserPath.jobSeeker,
                        );
                      },
                      child: Text(l10n.uploadDocumentsActionRepair),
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
          final theme = Theme.of(context);
          return Scaffold(
            appBar: AppBar(
              title: Text(
                _editing ? l10n.editRepairRequest : l10n.postRepairRequest,
              ),
            ),
            body: Form(
              key: _key,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  AppTextField(
                    label: l10n.repairTitleLabel,
                    controller: _title,
                    isRequired: true,
                    enabled: !busy,
                    maxLength: 120,
                    validator: (v) {
                      final n = v?.trim().length ?? 0;
                      return n < 3 || n > 120
                          ? l10n.repairTitleLengthError
                          : null;
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: l10n.repairDescriptionLabel,
                    controller: _description,
                    isRequired: true,
                    maxLength: 2000,
                    minLines: 4,
                    maxLines: 6,
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) || (v!.trim().length > 2000)
                        ? l10n.repairDescriptionError
                        : null,
                  ),
                  const SizedBox(height: 16),
                  _buildSkillsPicker(theme, busy),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          label: l10n.budgetMinLabel,
                          controller: _min,
                          isRequired: true,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          validator: (v) => _numberError(v, false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          label: l10n.budgetMaxLabel,
                          controller: _max,
                          isRequired: true,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          validator: (v) => _numberError(v, true),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    label: l10n.locationLabel,
                    controller: _location,
                    isRequired: true,
                    validator: (v) => v?.trim().isEmpty ?? true
                        ? l10n.repairLocationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppPhoneInputField(
                    label: l10n.contactPhoneLabel,
                    countryCodeController: _countryCode,
                    phoneController: _phone,
                    enabled: !busy,
                    helperText: l10n.repairContactPhoneHelper,
                  ),
                  const SizedBox(height: 24),
                  AppButton.primary(
                    text: _editing ? l10n.save : l10n.postRepairRequest,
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
  }

  String? _numberError(String? value, bool isMax) {
    final n = double.tryParse(value?.trim() ?? '');
    final l10n = S.of(context);
    if (n == null || n < 0) return l10n.repairBudgetNumberError;
    if (isMax) {
      final min = double.tryParse(_min.text.trim());
      if (min != null && n < min) return l10n.repairBudgetRangeError;
    }
    return null;
  }

  void _selectSkill(SkillEntity skill) {
    if (_selectedSkills.any((selected) => selected.id == skill.id)) return;
    if (_selectedSkills.length >= _maxSkills) return;
    setState(() {
      _selectedSkills.add(skill);
      if (!skill.id.startsWith('custom:')) _skillSelectionError = false;
      _skillSearch.clear();
      _showSkillOptions = false;
    });
  }

  void _addTypedSkill() {
    final name = _skillSearch.text.trim();
    if (name.isEmpty || _selectedSkills.length >= _maxSkills) return;
    final match = _skills.where(
      (skill) => skill.name.toLowerCase() == name.toLowerCase(),
    );
    if (match.isNotEmpty) {
      _selectSkill(match.first);
      return;
    }
    if (_selectedSkills.any(
      (skill) => skill.name.toLowerCase() == name.toLowerCase(),
    )) {
      return;
    }
    _selectSkill(SkillEntity(id: 'custom:${name.toLowerCase()}', name: name));
  }

  Widget _buildSkillsPicker(ThemeData theme, bool busy) {
    final l10n = S.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    final query = _skillSearch.text.trim().toLowerCase();
    final matches = _skills
        .where(
          (skill) =>
              skill.name.toLowerCase().contains(query) &&
              !_selectedSkills.any((selected) => selected.id == skill.id),
        )
        .toList();
    final canAddTyped =
        query.isNotEmpty &&
        matches.isEmpty &&
        !_selectedSkills.any((skill) => skill.name.toLowerCase() == query);
    final atLimit = _selectedSkills.length >= _maxSkills;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.skillRequiredLabel, style: textTheme.labelLarge),
        const SizedBox(height: 8),
        AppTextField(
          controller: _skillSearch,
          hint: l10n.repairSkillSearchHint,
          enabled: !busy && !atLimit,
          prefixIcon: const Icon(Icons.search_rounded, size: 20),
          suffixIcon: Icon(
            _showSkillOptions ? Icons.expand_less : Icons.expand_more,
          ),
          onTap: () => setState(() => _showSkillOptions = true),
          onChanged: (_) => setState(() => _showSkillOptions = true),
        ),
        if (_showSkillOptions && !busy && !atLimit) ...[
          const SizedBox(height: 6),
          Container(
            constraints: const BoxConstraints(maxHeight: 156),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.outlineVariant),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 4),
              shrinkWrap: true,
              children: [
                ...matches
                    .take(3)
                    .map(
                      (skill) => ListTile(
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        title: Text(
                          skill.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => _selectSkill(skill),
                      ),
                    ),
                if (canAddTyped)
                  ListTile(
                    dense: true,
                    visualDensity: VisualDensity.compact,
                    leading: const Icon(Icons.add_circle_outline),
                    title: Text(l10n.addRepairSkill(_skillSearch.text.trim())),
                    onTap: _addTypedSkill,
                  )
                else if (matches.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      l10n.repairNoMatchingSkills,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        if (_selectedSkills.isNotEmpty) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _selectedSkills.map((skill) {
                return Chip(
                  label: Text(skill.name),
                  deleteIcon: const Icon(Icons.close, size: 18),
                  onDeleted: busy
                      ? null
                      : () => setState(() => _selectedSkills.remove(skill)),
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                );
              }).toList(),
            ),
          ),
        ],
        const SizedBox(height: 6),
        Text(
          atLimit
              ? l10n.repairSkillLimitReached
              : '${l10n.repairSkillsHint}  ${_selectedSkills.length}/$_maxSkills',
          style: textTheme.bodySmall?.copyWith(
            color: atLimit ? colors.error : colors.onSurfaceVariant,
          ),
        ),
        if (_skillSelectionError) ...[
          const SizedBox(height: 4),
          Text(
            l10n.selectRepairSkill,
            style: textTheme.bodySmall?.copyWith(color: colors.error),
          ),
        ],
      ],
    );
  }
}
