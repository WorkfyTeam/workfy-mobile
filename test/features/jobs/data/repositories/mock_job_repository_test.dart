import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/jobs/data/models/job_model.dart';
import 'package:workbridge/generated/l10n.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await S.load(const Locale('en'));
  });

  test('JobModel.fromJson parses OpenAPI Job object properly', () {
    final json = {
      'id': 'job-uuid-1',
      'title': 'Senior UI Designer',
      'description': 'Design user interfaces',
      'location': 'Cairo',
      'jobType': 'part_time',
      'payMin': 15000,
      'payMax': 25000,
      'payPeriod': 'month',
      'positionsCount': 2,
      'startDate': '2026-03-01T00:00:00.000Z',
      'endDate': '2026-06-01T00:00:00.000Z',
      'status': 'open',
      'businessName': 'Acme Corp',
      'skills': [
        {'id': 's1', 'name': 'Figma', 'category': 'Design'}
      ],
      'applicationsCount': 5,
      'createdAt': '2026-01-15T00:00:00.000Z',
    };

    final model = JobModel.fromJson(json);

    expect(model.id, 'job-uuid-1');
    expect(model.title, 'Senior UI Designer');
    expect(model.jobType, JobType.partTime);
    expect(model.payMin, 15000.0);
    expect(model.payMax, 25000.0);
    expect(model.payPeriod, PayPeriod.month);
    expect(model.skills.first.id, 's1');
    expect(model.skills.first.name, 'Figma');
    expect(model.salaryText(S.current), '15000 - 25000 EGP Per Month');
  });
}
