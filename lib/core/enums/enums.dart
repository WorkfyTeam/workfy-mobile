import 'package:workbridge/generated/l10n.dart';

enum Role {
  jobSeeker('job_seeker'),
  businessOwner('business_owner'),
  homeowner('homeowner'),
  admin('admin');

  final String value;
  const Role(this.value);

  String toJson() => value;

  static Role fromJson(String? value) {
    return Role.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => Role.jobSeeker,
    );
  }
}

enum JobType {
  partTime('part_time'),
  temp('temp'),
  side('side'),
  informalFullTime('informal_full_time');

  final String value;
  const JobType(this.value);

  String toJson() => value;

  static JobType fromJson(String? value) {
    return JobType.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => JobType.partTime,
    );
  }
}

enum PayPeriod {
  hour('hour'),
  day('day'),
  week('week'),
  month('month'),
  project('project');

  final String value;
  const PayPeriod(this.value);

  String toJson() => value;

  static PayPeriod fromJson(String? value) {
    return PayPeriod.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => PayPeriod.project,
    );
  }
}

enum JobStatus {
  open('open'),
  filled('filled'),
  closed('closed');

  final String value;
  const JobStatus(this.value);

  String toJson() => value;

  static JobStatus fromJson(String? value) {
    return JobStatus.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => JobStatus.open,
    );
  }
}

enum ApplicationStatus {
  applied('applied'),
  accepted('accepted'),
  rejected('rejected'),
  withdrawn('withdrawn'),
  completed('completed');

  final String value;
  const ApplicationStatus(this.value);

  String toJson() => value;

  static ApplicationStatus fromJson(String? value) {
    return ApplicationStatus.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => ApplicationStatus.applied,
    );
  }
}

enum DocumentType {
  nationalIdFront('national_id_front'),
  nationalIdBack('national_id_back'),
  criminalRecord('criminal_record');

  final String value;
  const DocumentType(this.value);

  String toJson() => value;

  static DocumentType fromJson(String? value) {
    return DocumentType.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => DocumentType.nationalIdFront,
    );
  }
}

enum DocumentStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected');

  final String value;
  const DocumentStatus(this.value);

  String toJson() => value;

  static DocumentStatus fromJson(String? value) {
    return DocumentStatus.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => DocumentStatus.pending,
    );
  }
}

enum RepairStatus {
  open('open'),
  assigned('assigned'),
  completed('completed'),
  cancelled('cancelled');

  final String value;
  const RepairStatus(this.value);

  String toJson() => value;

  static RepairStatus fromJson(String? value) {
    return RepairStatus.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => RepairStatus.open,
    );
  }
}

enum RepairApplicationStatus {
  applied('applied'),
  accepted('accepted'),
  rejected('rejected'),
  withdrawn('withdrawn');

  final String value;
  const RepairApplicationStatus(this.value);

  String toJson() => value;

  static RepairApplicationStatus fromJson(String? value) {
    return RepairApplicationStatus.values.firstWhere(
      (e) => e.value == value || e.name == value,
      orElse: () => RepairApplicationStatus.applied,
    );
  }
}

extension RoleL10n on Role {
  String label(S l10n) {
    switch (this) {
      case Role.jobSeeker:
        return l10n.jobSeeker;
      case Role.businessOwner:
        return l10n.businessOwner;
      case Role.homeowner:
      case Role.admin:
        return l10n.user;
    }
  }
}

extension JobTypeL10n on JobType {
  String label(S l10n) {
    switch (this) {
      case JobType.partTime:
        return l10n.jobTypePartTime;
      case JobType.temp:
        return l10n.jobTypeTemp;
      case JobType.side:
        return l10n.jobTypeSide;
      case JobType.informalFullTime:
        return l10n.jobTypeInformalFullTime;
    }
  }
}

extension PayPeriodL10n on PayPeriod {
  String label(S l10n) {
    switch (this) {
      case PayPeriod.hour:
        return l10n.payPeriodHour;
      case PayPeriod.day:
        return l10n.payPeriodDay;
      case PayPeriod.week:
        return l10n.payPeriodWeek;
      case PayPeriod.month:
        return l10n.payPeriodMonth;
      case PayPeriod.project:
        return l10n.payPeriodProject;
    }
  }
}

extension ApplicationStatusL10n on ApplicationStatus {
  String label(S l10n) {
    switch (this) {
      case ApplicationStatus.applied:
        return l10n.statusApplied;
      case ApplicationStatus.accepted:
        return l10n.statusAccepted;
      case ApplicationStatus.rejected:
        return l10n.statusRejected;
      case ApplicationStatus.withdrawn:
        return l10n.statusWithdrawn;
      case ApplicationStatus.completed:
        return l10n.statusCompleted;
    }
  }
}

extension RepairStatusL10n on RepairStatus {
  String label(S l10n) {
    switch (this) {
      case RepairStatus.open:
        return l10n.repairStatusOpen;
      case RepairStatus.assigned:
        return l10n.repairStatusAssigned;
      case RepairStatus.completed:
        return l10n.repairStatusCompleted;
      case RepairStatus.cancelled:
        return l10n.repairStatusCancelled;
    }
  }
}

extension RepairApplicationStatusL10n on RepairApplicationStatus {
  String label(S l10n) {
    switch (this) {
      case RepairApplicationStatus.applied:
        return l10n.statusApplied;
      case RepairApplicationStatus.accepted:
        return l10n.statusAccepted;
      case RepairApplicationStatus.rejected:
        return l10n.statusRejected;
      case RepairApplicationStatus.withdrawn:
        return l10n.statusWithdrawn;
    }
  }
}

extension DocumentTypeL10n on DocumentType {
  String label(S l10n) {
    switch (this) {
      case DocumentType.nationalIdFront:
      case DocumentType.nationalIdBack:
        return l10n.nationalIDCard;
      case DocumentType.criminalRecord:
        return l10n.criminalRecord;
    }
  }
}
