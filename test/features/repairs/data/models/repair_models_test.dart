import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/repairs/data/models/repair_application_model.dart';
import 'package:workbridge/features/repairs/data/models/repair_request_model.dart';
import 'package:workbridge/features/repairs/data/models/repair_review_model.dart';

void main() {
  group('RepairRequestModel', () {
    test(
      'parses public/owner JSON with string decimals and nested objects',
      () {
        final json = {
          'id': 'req-1',
          'title': 'Kitchen socket sparks',
          'description': 'Two sockets near sink',
          'location': 'Nasr City, Cairo',
          'budgetMin': '500.50',
          'budgetMax': 1200,
          'status': 'open',
          'createdAt': '2026-04-01T10:00:00.000Z',
          'updatedAt': '2026-04-01T12:00:00.000Z',
          'skill': {'id': 'skill-1', 'name': 'Electrical'},
          'homeowner': {
            'id': 'owner-1',
            'firstName': 'Mona',
            'averageScore': '4.75',
            'reviewCount': 4,
          },
          'contactPhone': '+201001234567',
          'assignedWorkerId': null,
          'applicationsCount': 3,
        };

        final model = RepairRequestModel.fromJson(json);

        expect(model.id, 'req-1');
        expect(model.title, 'Kitchen socket sparks');
        expect(model.budgetMin, 500.50);
        expect(model.budgetMax, 1200.0);
        expect(model.status, RepairStatus.open);
        expect(model.skillId, 'skill-1');
        expect(model.skillName, 'Electrical');
        expect(model.homeownerId, 'owner-1');
        expect(model.homeownerFirstName, 'Mona');
        expect(model.homeownerAverageScore, 4.75);
        expect(model.homeownerReviewCount, 4);
        expect(model.contactPhone, '+201001234567');
        expect(model.applicationsCount, 3);
        expect(model.updatedAt, DateTime.parse('2026-04-01T12:00:00.000Z'));
      },
    );

    test('toCreateJson includes contactPhone only when non-empty', () {
      final withPhone = RepairRequestModel(
        id: '',
        title: 'Fix leak',
        description: 'Under sink',
        location: 'Maadi',
        skillId: 'skill-2',
        budgetMin: 300,
        budgetMax: 600,
        contactPhone: '+201009998877',
        status: RepairStatus.open,
        createdAt: DateTime.parse('2026-04-01T10:00:00.000Z'),
      );

      expect(withPhone.toCreateJson(), {
        'title': 'Fix leak',
        'description': 'Under sink',
        'location': 'Maadi',
        'skillId': 'skill-2',
        'budgetMin': 300.0,
        'budgetMax': 600.0,
        'contactPhone': '+201009998877',
      });

      final withoutPhone = RepairRequestModel(
        id: '',
        title: 'Fix leak',
        description: 'Under sink',
        location: 'Maadi',
        skillId: 'skill-2',
        budgetMin: 300,
        budgetMax: 600,
        contactPhone: '',
        status: RepairStatus.open,
        createdAt: DateTime.parse('2026-04-01T10:00:00.000Z'),
      );

      expect(withoutPhone.toCreateJson().containsKey('contactPhone'), isFalse);
    });

    test(
      'buildUpdateJson includes only non-null fields and cancelled status',
      () {
        final payload = RepairRequestModel.buildUpdateJson(
          title: 'Updated title',
          budgetMax: 1500,
          status: RepairStatus.cancelled,
        );

        expect(payload, {
          'title': 'Updated title',
          'budgetMax': 1500.0,
          'status': 'cancelled',
        });
      },
    );
  });

  group('RepairApplicationModel', () {
    test('parses base RepairApplication shape', () {
      final json = {
        'id': 'app-1',
        'requestId': 'req-1',
        'seekerId': 'seeker-1',
        'status': 'applied',
        'appliedAt': '2026-04-02T09:00:00.000Z',
        'decidedAt': null,
      };

      final model = RepairApplicationModel.fromJson(json);

      expect(model.id, 'app-1');
      expect(model.requestId, 'req-1');
      expect(model.seekerId, 'seeker-1');
      expect(model.status, RepairApplicationStatus.applied);
      expect(model.decidedAt, isNull);
      expect(model.worker, isNull);
      expect(model.request, isNull);
    });

    test(
      'parses RepairApplicantView shape with applicationId and nested worker',
      () {
        final json = {
          'applicationId': 'app-2',
          'status': 'applied',
          'appliedAt': '2026-04-02T09:30:00.000Z',
          'worker': {
            'id': 'worker-1',
            'firstName': 'Ahmed',
            'lastName': 'Ali',
            'bio': 'Licensed electrician',
            'location': 'Giza',
            'skills': [
              {'id': 'skill-1', 'name': 'Electrical'},
            ],
            'averageScore': '4.8',
            'reviewCount': 12,
          },
        };

        final model = RepairApplicationModel.fromJson(json);

        expect(model.id, 'app-2');
        expect(model.seekerId, 'worker-1');
        expect(model.status, RepairApplicationStatus.applied);
        expect(model.worker, isNotNull);
        expect(model.worker!.fullName, 'Ahmed Ali');
        expect(model.worker!.skills.length, 1);
        expect(model.worker!.skills.first.name, 'Electrical');
        expect(model.worker!.averageScore, 4.8);
        expect(model.worker!.reviewCount, 12);
      },
    );

    test(
      'parses MyRepairApplicationView shape and exposes contactPhone only when accepted',
      () {
        final acceptedJson = {
          'id': 'app-3',
          'status': 'accepted',
          'appliedAt': '2026-04-02T09:00:00.000Z',
          'decidedAt': '2026-04-02T11:00:00.000Z',
          'request': {
            'id': 'req-1',
            'title': 'Kitchen socket sparks',
            'location': 'Nasr City',
            'budgetMin': '500',
            'budgetMax': '1200',
            'status': 'assigned',
            'contactPhone': '+201001234567',
          },
        };

        final acceptedModel = RepairApplicationModel.fromJson(acceptedJson);
        expect(acceptedModel.id, 'app-3');
        expect(acceptedModel.requestId, 'req-1');
        expect(acceptedModel.request, isNotNull);
        expect(acceptedModel.request!.budgetMin, 500.0);
        expect(acceptedModel.request!.budgetMax, 1200.0);
        expect(acceptedModel.request!.status, RepairStatus.assigned);
        expect(acceptedModel.request!.contactPhone, '+201001234567');

        final appliedJson = {
          'id': 'app-4',
          'status': 'applied',
          'appliedAt': '2026-04-02T09:00:00.000Z',
          'request': {
            'id': 'req-2',
            'title': 'Pipe leak',
            'location': 'Maadi',
            'budgetMin': 200,
            'budgetMax': 400,
            'status': 'open',
            'contactPhone': '+201001234567',
          },
        };

        final appliedModel = RepairApplicationModel.fromJson(appliedJson);
        expect(appliedModel.request!.contactPhone, isNull);
      },
    );
  });

  group('RepairReviewModel & UserReviewsSummaryModel', () {
    test('parses UserReviewsSummaryModel with nested reviews', () {
      final json = {
        'averageScore': '4.5',
        'reviewCount': 2,
        'data': [
          {
            'id': 'rev-1',
            'requestId': 'req-1',
            'reviewer': {
              'id': 'owner-1',
              'firstName': 'Mona',
              'role': 'homeowner',
            },
            'reviewee': {
              'id': 'worker-1',
              'firstName': 'Ahmed',
            },
            'score': 5,
            'comment': 'Great work',
            'createdAt': '2026-04-03T15:00:00.000Z',
          },
        ],
        'pagination': {
          'page': 1,
          'limit': 20,
          'total': 2,
          'totalPages': 1,
        },
      };

      final summary = UserReviewsSummaryModel.fromJson(json);

      expect(summary.averageScore, 4.5);
      expect(summary.reviewCount, 2);
      expect(summary.reviews.length, 1);
      final review = summary.reviews.first;
      expect(review.id, 'rev-1');
      expect(review.reviewerFirstName, 'Mona');
      expect(review.reviewerRole, Role.homeowner);
      expect(review.revieweeFirstName, 'Ahmed');
      expect(review.score, 5);
      expect(review.comment, 'Great work');
    });
  });
}
