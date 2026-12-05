import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/jobs/data/datasources/job_remote_data_source.dart';

class _InMemorySecureStorage extends Fake implements FlutterSecureStorage {
  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => null;
}

class _StubHttpClientAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  RequestOptions? lastOptions;

  _StubHttpClientAdapter(this.handler);

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    lastOptions = options;
    return handler(options);
  }
}

void main() {
  late SecureStorageService storageService;

  setUp(() {
    storageService = SecureStorageService(storage: _InMemorySecureStorage());
  });

  test('getSkills calls GET /skills and parses SkillModel list', () async {
    final dio = Dio();
    final adapter = _StubHttpClientAdapter((_) async {
      return ResponseBody.fromString(
        jsonEncode([
          {'id': 'uuid-1', 'name': 'Barista', 'category': 'Hospitality'},
          {'id': 'uuid-2', 'name': 'Driving', 'category': null},
        ]),
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    });
    dio.httpClientAdapter = adapter;

    final dataSource = JobRemoteDataSourceImpl(DioClient(dio, storageService));
    final skills = await dataSource.getSkills();

    expect(adapter.lastOptions?.path, ApiConstants.skills);
    expect(adapter.lastOptions?.method, 'GET');
    expect(skills.length, 2);
    expect(skills[0].id, 'uuid-1');
    expect(skills[0].name, 'Barista');
    expect(skills[1].category, isNull);
  });

  test(
    'createJob calls POST /business/create-job with CreateJobRequest payload',
    () async {
      final dio = Dio();
      final adapter = _StubHttpClientAdapter((_) async {
        return ResponseBody.fromString(
          jsonEncode({
            'id': 'job-1',
            'title': 'Cashier',
            'description': 'Handle checkout',
            'location': 'Cairo',
            'jobType': 'temp',
            'payMin': 300,
            'payMax': 500,
            'payPeriod': 'day',
            'positionsCount': 2,
            'startDate': '2026-12-01T00:00:00.000Z',
            'endDate': null,
            'status': 'open',
            'businessName': 'Cafe Nile',
            'skills': [
              {'id': 'uuid-1', 'name': 'POS', 'category': 'Retail'},
            ],
            'applicationsCount': 0,
            'createdAt': '2026-11-01T00:00:00.000Z',
          }),
          201,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });
      dio.httpClientAdapter = adapter;

      final dataSource = JobRemoteDataSourceImpl(
        DioClient(dio, storageService),
      );
      final job = await dataSource.createJob(
        title: 'Cashier',
        description: 'Handle checkout',
        location: 'Cairo',
        jobType: JobType.temp,
        payMin: 300,
        payMax: 500,
        payPeriod: PayPeriod.day,
        positionsCount: 2,
        startDate: DateTime(2026, 12, 1),
        endDate: null,
        skillIds: const ['uuid-1'],
      );

      expect(adapter.lastOptions?.path, ApiConstants.businessCreateJob);
      expect(adapter.lastOptions?.method, 'POST');
      expect(adapter.lastOptions?.data, {
        'title': 'Cashier',
        'description': 'Handle checkout',
        'location': 'Cairo',
        'jobType': 'temp',
        'payMin': 300.0,
        'payMax': 500.0,
        'payPeriod': 'day',
        'positionsCount': 2,
        'startDate': '2026-12-01',
        'endDate': null,
        'skillIds': ['uuid-1'],
      });
      expect(job.id, 'job-1');
    },
  );
}
