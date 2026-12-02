import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/widgets/app_button.dart';
import 'package:workbridge/core/widgets/app_text_field.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/injection_container.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _companyController = TextEditingController();
  final _locationController = TextEditingController();
  final _salaryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _skillsController = TextEditingController();
  String _jobType = 'Full-time';

  @override
  void dispose() {
    _titleController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    _descriptionController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  void _publishJob() {
    if (!_formKey.currentState!.validate()) return;

    final job = JobEntity(
      id: 'local_${DateTime.now().microsecondsSinceEpoch}',
      title: _titleController.text.trim(),
      companyName: _companyController.text.trim(),
      companyLogo: '',
      location: _locationController.text.trim(),
      jobType: _jobType,
      salary: _salaryController.text.trim(),
      matchPercentage: 0,
      tags: _skillsController.text
          .split(',')
          .map((skill) => skill.trim())
          .where((skill) => skill.isNotEmpty)
          .toSet()
          .toList(),
      description: _descriptionController.text.trim(),
    );

    sl<JobRepository>().addJob(job);
    context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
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
                            'Share the details and reach the right people.',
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
              AppTextField(
                label: 'Job title',
                hint: 'e.g. Product Designer',
                controller: _titleController,
                isRequired: true,
                textInputAction: TextInputAction.next,
                validator: _requiredValidator,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Company name',
                hint: 'Your company',
                controller: _companyController,
                isRequired: true,
                textInputAction: TextInputAction.next,
                validator: _requiredValidator,
                prefixIcon: const Icon(Icons.business_outlined),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Location',
                hint: 'City or "Remote"',
                controller: _locationController,
                isRequired: true,
                textInputAction: TextInputAction.next,
                validator: _requiredValidator,
                prefixIcon: const Icon(Icons.location_on_outlined),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _jobType,
                decoration: InputDecoration(
                  labelText: 'Employment type',
                  filled: true,
                  fillColor: colors.surfaceContainer,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: colors.outlineVariant),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: colors.outlineVariant),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Full-time',
                    child: Text('Full-time'),
                  ),
                  DropdownMenuItem(
                    value: 'Part-time',
                    child: Text('Part-time'),
                  ),
                  DropdownMenuItem(value: 'Contract', child: Text('Contract')),
                  DropdownMenuItem(value: 'Remote', child: Text('Remote')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _jobType = value);
                },
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Monthly salary',
                hint: 'e.g. 25,000 EGP / Month',
                controller: _salaryController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.payments_outlined),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'About the role',
                hint: 'Tell candidates what they will work on...',
                controller: _descriptionController,
                isRequired: true,
                minLines: 4,
                maxLines: 6,
                validator: _requiredValidator,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Skills',
                hint: 'Add skills separated by commas',
                controller: _skillsController,
                helperText: 'For example: Flutter, Dart, UI design',
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 24),
              AppButton.primary(
                text: 'Publish job',
                leadingIcon: const Icon(Icons.add_rounded),
                onPressed: _publishJob,
              ),
              const SizedBox(height: 10),
              Text(
                'This is a demo post and is only saved on this device for now.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    return null;
  }
}
