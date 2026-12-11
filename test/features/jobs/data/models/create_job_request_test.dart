import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/jobs/data/models/create_job_request.dart';

void main() {
  test('CreateJobRequest.formatDate formats strictly as YYYY-MM-DD', () {
    expect(CreateJobRequest.formatDate(DateTime(2026, 3, 5)), '2026-03-05');
    expect(CreateJobRequest.formatDate(DateTime(2026, 12, 31)), '2026-12-31');
  });

  test(
    'CreateJobRequest.toJson serializes all fields strictly and excludes unsupported fields',
    () {
      final request = CreateJobRequest(
        title: '  Barista  ',
        description: '  Prepare specialty coffee  ',
        location: '  Cairo  ',
        jobType: JobType.informalFullTime,
        payMin: 5000,
        payMax: 7500,
        payPeriod: PayPeriod.month,
        positionsCount: 2,
        startDate: DateTime(2026, 12, 1),
        endDate: DateTime(2026, 12, 31),
        skillIds: const ['uuid-1', 'uuid-2'],
      );

      final json = request.toJson();

      expect(json, {
        'title': 'Barista',
        'description': 'Prepare specialty coffee',
        'location': 'Cairo',
        'jobType': 'informal_full_time',
        'payMin': 5000.0,
        'payMax': 7500.0,
        'payPeriod': 'month',
        'positionsCount': 2,
        'startDate': '2026-12-01',
        'endDate': '2026-12-31',
        'skillIds': ['uuid-1', 'uuid-2'],
      });
      expect(json.containsKey('businessName'), isFalse);
      expect(json.containsKey('experience'), isFalse);
      expect(json.containsKey('status'), isFalse);
    },
  );

  test('CreateJobRequest.toJson serializes null endDate as null', () {
    final request = CreateJobRequest(
      title: 'Cashier',
      description: 'Handle POS',
      location: 'Giza',
      jobType: JobType.side,
      payMin: 100,
      payMax: 150,
      payPeriod: PayPeriod.hour,
      startDate: DateTime(2026, 1, 9),
      endDate: null,
      skillIds: const ['uuid-1'],
    );

    final json = request.toJson();

    expect(json['endDate'], isNull);
    expect(json['positionsCount'], 1);
    expect(json['jobType'], 'side');
    expect(json['payPeriod'], 'hour');
    expect(json['startDate'], '2026-01-09');
  });
}
