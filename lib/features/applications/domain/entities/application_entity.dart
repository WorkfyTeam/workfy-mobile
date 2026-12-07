import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/availability_entity.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class ApplicationEntity extends Equatable {
  final String id;
  final String jobId;
  final String seekerId;
  final ApplicationStatus status;
  final DateTime appliedAt;
  final DateTime? decidedAt;

  // Nested Job summary fields (for Job Seeker views)
  final String? jobTitle;
  final String? businessName;
  final String? jobLocation;
  final JobType? jobType;
  final double? payMin;
  final double? payMax;
  final PayPeriod? payPeriod;
  final String? jobDescription;
  final String? contactEmail;

  // Nested Applicant/Seeker fields (for Business Owner views)
  final String? applicantFirstName;
  final String? applicantLastName;
  final String? applicantEmail;
  final bool applicantIsVerified;
  final String? applicantBio;
  final String? applicantLocation;
  final List<JobType> applicantJobPreferences;
  final List<SkillEntity> applicantSkills;
  final List<AvailabilityEntity> applicantAvailability;

  const ApplicationEntity({
    required this.id,
    required this.jobId,
    required this.seekerId,
    required this.status,
    required this.appliedAt,
    this.decidedAt,
    this.jobTitle,
    this.businessName,
    this.jobLocation,
    this.jobType,
    this.payMin,
    this.payMax,
    this.payPeriod,
    this.jobDescription,
    this.contactEmail,
    this.applicantFirstName,
    this.applicantLastName,
    this.applicantEmail,
    this.applicantIsVerified = false,
    this.applicantBio,
    this.applicantLocation,
    this.applicantJobPreferences = const [],
    this.applicantSkills = const [],
    this.applicantAvailability = const [],
  });

  String get applicantFullName {
    final name = '${applicantFirstName ?? ''} ${applicantLastName ?? ''}'.trim();
    return name.isNotEmpty ? name : 'Applicant';
  }

  String get salaryText {
    if (payMin == null || payMax == null) return '';
    final period = payPeriod?.label ?? '';
    if (payMin == payMax) {
      return '${payMin!.toStringAsFixed(0)} EGP $period';
    }
    return '${payMin!.toStringAsFixed(0)} - ${payMax!.toStringAsFixed(0)} EGP $period';
  }

  ApplicationEntity copyWith({
    String? id,
    String? jobId,
    String? seekerId,
    ApplicationStatus? status,
    DateTime? appliedAt,
    DateTime? decidedAt,
    String? jobTitle,
    String? businessName,
    String? jobLocation,
    JobType? jobType,
    double? payMin,
    double? payMax,
    PayPeriod? payPeriod,
    String? jobDescription,
    String? contactEmail,
    String? applicantFirstName,
    String? applicantLastName,
    String? applicantEmail,
    bool? applicantIsVerified,
    String? applicantBio,
    String? applicantLocation,
    List<JobType>? applicantJobPreferences,
    List<SkillEntity>? applicantSkills,
    List<AvailabilityEntity>? applicantAvailability,
  }) {
    return ApplicationEntity(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      seekerId: seekerId ?? this.seekerId,
      status: status ?? this.status,
      appliedAt: appliedAt ?? this.appliedAt,
      decidedAt: decidedAt ?? this.decidedAt,
      jobTitle: jobTitle ?? this.jobTitle,
      businessName: businessName ?? this.businessName,
      jobLocation: jobLocation ?? this.jobLocation,
      jobType: jobType ?? this.jobType,
      payMin: payMin ?? this.payMin,
      payMax: payMax ?? this.payMax,
      payPeriod: payPeriod ?? this.payPeriod,
      jobDescription: jobDescription ?? this.jobDescription,
      contactEmail: contactEmail ?? this.contactEmail,
      applicantFirstName: applicantFirstName ?? this.applicantFirstName,
      applicantLastName: applicantLastName ?? this.applicantLastName,
      applicantEmail: applicantEmail ?? this.applicantEmail,
      applicantIsVerified: applicantIsVerified ?? this.applicantIsVerified,
      applicantBio: applicantBio ?? this.applicantBio,
      applicantLocation: applicantLocation ?? this.applicantLocation,
      applicantJobPreferences: applicantJobPreferences ?? this.applicantJobPreferences,
      applicantSkills: applicantSkills ?? this.applicantSkills,
      applicantAvailability: applicantAvailability ?? this.applicantAvailability,
    );
  }

  @override
  List<Object?> get props => [
        id,
        jobId,
        seekerId,
        status,
        appliedAt,
        decidedAt,
        jobTitle,
        businessName,
        jobLocation,
        jobType,
        payMin,
        payMax,
        payPeriod,
        jobDescription,
        contactEmail,
        applicantFirstName,
        applicantLastName,
        applicantEmail,
        applicantIsVerified,
        applicantBio,
        applicantLocation,
        applicantJobPreferences,
        applicantSkills,
        applicantAvailability,
      ];
}
