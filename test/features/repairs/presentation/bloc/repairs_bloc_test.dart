import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_application_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_request_entity.dart';
import 'package:workbridge/features/repairs/domain/entities/repair_review_entity.dart';
import 'package:workbridge/features/repairs/domain/repositories/repairs_repository.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';

class _StubRepairsRepository implements RepairsRepository {
  Either<Failure, RepairRequestEntity>? createRepairResult;
  Either<Failure, List<RepairRequestEntity>> openRepairsResult = const Right(
    [],
  );
  Either<Failure, List<RepairRequestEntity>> myRepairsResult = const Right([]);
  Either<Failure, RepairRequestEntity>? repairByIdResult;
  Either<Failure, RepairRequestEntity>? updateRepairResult;
  Either<Failure, List<RepairApplicationEntity>> applicantsResult = const Right(
    [],
  );
  Either<Failure, RepairRequestEntity>? completeRepairResult;
  Either<Failure, RepairApplicationEntity>? applyResult;
  Either<Failure, List<RepairApplicationEntity>> myApplicationsResult =
      const Right([]);
  Either<Failure, RepairApplicationEntity>? acceptResult;
  Either<Failure, RepairApplicationEntity>? rejectResult;
  Either<Failure, RepairApplicationEntity>? withdrawResult;
  Either<Failure, RepairReviewEntity>? submitReviewResult;
  Either<Failure, UserReviewsSummary>? userReviewsResult;

  @override
  Future<Either<Failure, RepairRequestEntity>> createRepair({
    required String title,
    required String description,
    required String location,
    String? skillId,
    required double budgetMin,
    required double budgetMax,
    String? contactPhone,
  }) async => createRepairResult!;

  @override
  Future<Either<Failure, List<RepairRequestEntity>>> getOpenRepairs({
    String? search,
    String? location,
    String? skillId,
    double? minBudget,
    int page = 1,
    int limit = 20,
  }) async => openRepairsResult;

  @override
  Future<Either<Failure, List<RepairRequestEntity>>> getMyRepairs({
    RepairStatus? status,
    int page = 1,
    int limit = 20,
  }) async => myRepairsResult;

  @override
  Future<Either<Failure, RepairRequestEntity>> getRepairById(String id) async =>
      repairByIdResult!;

  @override
  Future<Either<Failure, RepairRequestEntity>> updateOrCancelRepair(
    String id,
    Map<String, dynamic> payload,
  ) async => updateRepairResult!;

  @override
  Future<Either<Failure, List<RepairApplicationEntity>>> getRepairApplicants({
    required String repairId,
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async => applicantsResult;

  @override
  Future<Either<Failure, RepairRequestEntity>> completeRepair(
    String repairId,
  ) async => completeRepairResult!;

  @override
  Future<Either<Failure, RepairApplicationEntity>> applyToRepair(
    String repairId,
  ) async => applyResult!;

  @override
  Future<Either<Failure, List<RepairApplicationEntity>>>
  getMyRepairApplications({
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async => myApplicationsResult;

  @override
  Future<Either<Failure, RepairApplicationEntity>> acceptRepairApplication(
    String applicationId,
  ) async => acceptResult!;

  @override
  Future<Either<Failure, RepairApplicationEntity>> rejectRepairApplication(
    String applicationId,
  ) async => rejectResult!;

  @override
  Future<Either<Failure, RepairApplicationEntity>> withdrawRepairApplication(
    String applicationId,
  ) async => withdrawResult!;

  @override
  Future<Either<Failure, RepairReviewEntity>> submitRepairReview({
    required String repairId,
    required int score,
    String? comment,
  }) async => submitReviewResult!;

  @override
  Future<Either<Failure, UserReviewsSummary>> getUserReviews({
    required String userId,
    int page = 1,
    int limit = 20,
  }) async => userReviewsResult!;
}

void main() {
  late _StubRepairsRepository repository;
  late RepairsBloc bloc;

  final sampleRepair = RepairRequestEntity(
    id: 'req-1',
    title: 'Fix kitchen sink',
    description: 'Leaking pipe',
    location: 'Nasr City, Cairo',
    budgetMin: 300,
    budgetMax: 700,
    status: RepairStatus.open,
    createdAt: DateTime.parse('2026-04-01T10:00:00.000Z'),
  );

  final sampleApp1 = RepairApplicationEntity(
    id: 'app-1',
    requestId: 'req-1',
    seekerId: 'worker-1',
    status: RepairApplicationStatus.applied,
    appliedAt: DateTime.parse('2026-04-02T10:00:00.000Z'),
  );

  final sampleApp2 = RepairApplicationEntity(
    id: 'app-2',
    requestId: 'req-1',
    seekerId: 'worker-2',
    status: RepairApplicationStatus.applied,
    appliedAt: DateTime.parse('2026-04-02T10:05:00.000Z'),
  );

  final sampleReview = RepairReviewEntity(
    id: 'rev-1',
    requestId: 'req-1',
    reviewerId: 'owner-1',
    reviewerFirstName: 'Mona',
    reviewerRole: Role.homeowner,
    revieweeId: 'worker-1',
    revieweeFirstName: 'Ahmed',
    score: 5,
    comment: 'Excellent',
    createdAt: DateTime.parse('2026-04-03T10:00:00.000Z'),
  );

  setUp(() {
    repository = _StubRepairsRepository();
    bloc = RepairsBloc(repository);
  });

  tearDown(() async {
    await bloc.close();
  });

  test(
    'emits [RepairsLoading, OpenRepairsLoaded] on LoadOpenRepairsEvent',
    () async {
      repository.openRepairsResult = Right([sampleRepair]);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const LoadOpenRepairsEvent(search: 'sink'));
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const RepairsLoading(),
        OpenRepairsLoaded(repairs: [sampleRepair], searchQuery: 'sink'),
      ]);

      await sub.cancel();
    },
  );

  test(
    'emits [RepairsLoading, RepairCreatedSuccess] on CreateRepairEvent',
    () async {
      repository.createRepairResult = Right(sampleRepair);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(
        const CreateRepairEvent(
          title: 'Fix kitchen sink',
          description: 'Leaking pipe',
          location: 'Nasr City, Cairo',
          budgetMin: 300,
          budgetMax: 700,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const RepairsLoading(),
        RepairCreatedSuccess(sampleRepair),
      ]);

      await sub.cancel();
    },
  );

  test(
    'emits [RepairsLoading, RepairsFailure] when CreateRepairEvent fails',
    () async {
      const failure = ServerFailure('Validation failed', statusCode: 400);
      repository.createRepairResult = const Left(failure);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(
        const CreateRepairEvent(
          title: 'Fix',
          description: 'Pipe',
          location: 'Cairo',
          budgetMin: 300,
          budgetMax: 700,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const RepairsLoading(),
        const RepairsFailure(failure),
      ]);

      await sub.cancel();
    },
  );

  test(
    'AcceptRepairApplicationEvent updates loaded applicants list (accepts one, rejects others)',
    () async {
      final decidedAt = DateTime.parse('2026-04-02T12:00:00.000Z');
      final acceptedApp1 = sampleApp1.copyWith(
        status: RepairApplicationStatus.accepted,
        decidedAt: decidedAt,
      );

      repository.applicantsResult = Right([sampleApp1, sampleApp2]);
      repository.acceptResult = Right(acceptedApp1);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const LoadRepairApplicantsEvent(repairId: 'req-1'));
      await Future<void>.delayed(Duration.zero);

      bloc.add(const AcceptRepairApplicationEvent('app-1'));
      await Future<void>.delayed(Duration.zero);

      expect(states.length, 4);
      expect(states[0], const RepairsLoading());
      expect(
        states[1],
        RepairApplicantsLoaded(
          repairId: 'req-1',
          applicants: [sampleApp1, sampleApp2],
        ),
      );
      expect(
        states[2],
        RepairApplicationActionSuccess(
          message: 'Applicant accepted successfully',
          application: acceptedApp1,
        ),
      );
      final updatedLoaded = states[3] as RepairApplicantsLoaded;
      expect(
        updatedLoaded.applicants[0].status,
        RepairApplicationStatus.accepted,
      );
      expect(
        updatedLoaded.applicants[1].status,
        RepairApplicationStatus.rejected,
      );

      await sub.cancel();
    },
  );

  test(
    'WithdrawRepairApplicationEvent updates MyRepairApplicationsLoaded list',
    () async {
      final decidedAt = DateTime.parse('2026-04-02T13:00:00.000Z');
      final withdrawnApp = sampleApp1.copyWith(
        status: RepairApplicationStatus.withdrawn,
        decidedAt: decidedAt,
      );

      repository.myApplicationsResult = Right([sampleApp1]);
      repository.withdrawResult = Right(withdrawnApp);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const LoadMyRepairApplicationsEvent());
      await Future<void>.delayed(Duration.zero);

      bloc.add(const WithdrawRepairApplicationEvent('app-1'));
      await Future<void>.delayed(Duration.zero);

      expect(states.last, isA<MyRepairApplicationsLoaded>());
      final loaded = states.last as MyRepairApplicationsLoaded;
      expect(
        loaded.applications.first.status,
        RepairApplicationStatus.withdrawn,
      );

      await sub.cancel();
    },
  );

  test(
    'emits [RepairsLoading, RepairReviewSubmittedSuccess] on SubmitRepairReviewEvent',
    () async {
      repository.submitReviewResult = Right(sampleReview);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(
        const SubmitRepairReviewEvent(
          repairId: 'req-1',
          score: 5,
          comment: 'Excellent',
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const RepairsLoading(),
        RepairReviewSubmittedSuccess(sampleReview),
      ]);

      await sub.cancel();
    },
  );

  test(
    'emits [RepairsLoading, UserReviewsLoaded] on LoadUserReviewsEvent',
    () async {
      final summary = UserReviewsSummary(
        averageScore: 5.0,
        reviewCount: 1,
        reviews: [sampleReview],
      );
      repository.userReviewsResult = Right(summary);

      final states = <RepairsState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const LoadUserReviewsEvent(userId: 'worker-1'));
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const RepairsLoading(),
        UserReviewsLoaded(userId: 'worker-1', summary: summary),
      ]);

      await sub.cancel();
    },
  );
}
