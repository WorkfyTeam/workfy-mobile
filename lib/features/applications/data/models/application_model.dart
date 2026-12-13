import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/applications/domain/entities/application_entity.dart';
import 'package:workbridge/features/auth/data/models/availability_model.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';

class ApplicationModel extends ApplicationEntity {
  const ApplicationModel({
    required super.id,
    required super.jobId,
    required super.seekerId,
    required super.status,
    required super.appliedAt,
    super.decidedAt,
    super.jobTitle,
    super.businessName,
    super.jobLocation,
    super.jobType,
    super.payMin,
    super.payMax,
    super.payPeriod,
    super.jobDescription,
    super.contactEmail,
    super.applicantFirstName,
    super.applicantLastName,
    super.applicantEmail,
    super.applicantIsVerified,
    super.applicantBio,
    super.applicantLocation,
    super.applicantJobPreferences,
    super.applicantSkills,
    super.applicantAvailability,
  });

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    final rawAppliedAt = json['appliedAt'] ?? json['createdAt'];
    final appliedAtParsed = rawAppliedAt != null
        ? DateTime.parse(rawAppliedAt.toString())
        : DateTime.now();

    final rawDecidedAt = json['decidedAt'] ?? json['updatedAt'];
    final decidedAtParsed = rawDecidedAt != null && json['status'] != 'applied'
        ? DateTime.tryParse(rawDecidedAt.toString())
        : null;

    // Parse Job fields safely
    final jobMap = json['job'] is Map<String, dynamic>
        ? json['job'] as Map<String, dynamic>
        : json;
    final businessMap = jobMap['business'] is Map<String, dynamic>
        ? jobMap['business'] as Map<String, dynamic>
        : null;

    final jobTitleParsed =
        jobMap['title']?.toString() ?? json['jobTitle']?.toString();
    final businessNameParsed =
        jobMap['businessName']?.toString() ??
        businessMap?['name']?.toString() ??
        businessMap?['companyName']?.toString() ??
        json['businessName']?.toString();
    final jobLocationParsed =
        jobMap['location']?.toString() ?? json['jobLocation']?.toString();

    final rawJobType =
        jobMap['jobType']?.toString() ?? json['jobType']?.toString();
    final jobTypeParsed = rawJobType != null
        ? JobType.fromJson(rawJobType)
        : null;

    final payMinParsed = double.tryParse(
      jobMap['payMin']?.toString() ?? json['payMin']?.toString() ?? '',
    );
    final payMaxParsed = double.tryParse(
      jobMap['payMax']?.toString() ?? json['payMax']?.toString() ?? '',
    );

    final rawPayPeriod =
        jobMap['payPeriod']?.toString() ?? json['payPeriod']?.toString();
    final payPeriodParsed = rawPayPeriod != null
        ? PayPeriod.fromJson(rawPayPeriod)
        : null;

    final jobDescriptionParsed =
        jobMap['description']?.toString() ?? json['jobDescription']?.toString();
    final contactEmailParsed =
        jobMap['contactEmail']?.toString() ??
        businessMap?['email']?.toString() ??
        json['contactEmail']?.toString();

    // Parse Applicant / Seeker fields safely
    final seekerMap = json['seeker'] is Map<String, dynamic>
        ? json['seeker'] as Map<String, dynamic>
        : (json['applicant'] is Map<String, dynamic>
              ? json['applicant'] as Map<String, dynamic>
              : (json['user'] is Map<String, dynamic>
                    ? json['user'] as Map<String, dynamic>
                    : json));

    final userMap = seekerMap['user'] is Map<String, dynamic>
        ? seekerMap['user'] as Map<String, dynamic>
        : seekerMap;

    final seekerProfileMap = seekerMap['seekerProfile'] is Map<String, dynamic>
        ? seekerMap['seekerProfile'] as Map<String, dynamic>
        : seekerMap;

    final applicantFirstNameParsed =
        userMap['firstName']?.toString() ??
        userMap['firstname']?.toString() ??
        json['applicantFirstName']?.toString();
    final applicantLastNameParsed =
        userMap['lastName']?.toString() ??
        userMap['lastname']?.toString() ??
        json['applicantLastName']?.toString();
    final applicantEmailParsed =
        userMap['email']?.toString() ?? json['applicantEmail']?.toString();
    final applicantIsVerifiedParsed =
        (userMap['isVerified'] as bool?) ??
        (seekerMap['isVerified'] as bool?) ??
        (json['applicantIsVerified'] as bool?) ??
        false;

    final applicantBioParsed =
        seekerProfileMap['bio']?.toString() ?? json['applicantBio']?.toString();
    final applicantLocationParsed =
        seekerProfileMap['location']?.toString() ??
        json['applicantLocation']?.toString();

    // Job preferences
    final rawPrefs =
        (seekerProfileMap['jobPreferences'] ?? json['applicantJobPreferences'])
            as List? ??
        [];
    final prefsList = rawPrefs
        .map((e) => JobType.fromJson(e.toString()))
        .toList();

    // Skills
    final rawSkills =
        (seekerProfileMap['skills'] ?? json['applicantSkills']) as List? ?? [];
    final skillsList = rawSkills
        .whereType<Map<String, dynamic>>()
        .map((e) => SkillModel.fromJson(e))
        .toList();

    // Availability
    final rawAvail =
        (seekerProfileMap['availability'] ?? json['applicantAvailability'])
            as List? ??
        [];
    final availList = rawAvail
        .whereType<Map<String, dynamic>>()
        .map((e) => AvailabilityModel.fromJson(e))
        .toList();

    return ApplicationModel(
      id: (json['id'] ?? '').toString(),
      jobId: (json['jobId'] ?? jobMap['id'] ?? '').toString(),
      seekerId: (json['seekerId'] ?? seekerMap['id'] ?? userMap['id'] ?? '')
          .toString(),
      status: ApplicationStatus.fromJson(json['status']?.toString()),
      appliedAt: appliedAtParsed,
      decidedAt: decidedAtParsed,
      jobTitle: jobTitleParsed,
      businessName: businessNameParsed,
      jobLocation: jobLocationParsed,
      jobType: jobTypeParsed,
      payMin: payMinParsed,
      payMax: payMaxParsed,
      payPeriod: payPeriodParsed,
      jobDescription: jobDescriptionParsed,
      contactEmail: contactEmailParsed,
      applicantFirstName: applicantFirstNameParsed,
      applicantLastName: applicantLastNameParsed,
      applicantEmail: applicantEmailParsed,
      applicantIsVerified: applicantIsVerifiedParsed,
      applicantBio: applicantBioParsed,
      applicantLocation: applicantLocationParsed,
      applicantJobPreferences: prefsList,
      applicantSkills: skillsList,
      applicantAvailability: availList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jobId': jobId,
      'seekerId': seekerId,
      'status': status.toJson(),
      'appliedAt': appliedAt.toIso8601String(),
      'decidedAt': decidedAt?.toIso8601String(),
      'jobTitle': jobTitle,
      'businessName': businessName,
      'jobLocation': jobLocation,
      'jobType': jobType?.toJson(),
      'payMin': payMin,
      'payMax': payMax,
      'payPeriod': payPeriod?.toJson(),
      'jobDescription': jobDescription,
      'contactEmail': contactEmail,
      'applicantFirstName': applicantFirstName,
      'applicantLastName': applicantLastName,
      'applicantEmail': applicantEmail,
      'applicantIsVerified': applicantIsVerified,
      'applicantBio': applicantBio,
      'applicantLocation': applicantLocation,
      'applicantJobPreferences': applicantJobPreferences
          .map((e) => e.toJson())
          .toList(),
      'applicantSkills': applicantSkills
          .map((e) => (e as SkillModel).toJson())
          .toList(),
      'applicantAvailability': applicantAvailability
          .map((e) => (e as AvailabilityModel).toJson())
          .toList(),
    };
  }
}
