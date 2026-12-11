enum Role {
  jobSeeker('job_seeker'),
  businessOwner('business_owner'),
  admin('admin');

  final String value;
  const Role(this.value);

  static Role fromJson(String? value) {
    switch (value) {
      case 'business_owner':
        return Role.businessOwner;
      case 'admin':
        return Role.admin;
      case 'job_seeker':
      default:
        return Role.jobSeeker;
    }
  }

  String toJson() => value;
}

enum JobType {
  partTime('part_time', 'Part Time'),
  temp('temp', 'Temporary'),
  side('side', 'Side Gig'),
  informalFullTime('informal_full_time', 'Informal Full Time');

  final String value;
  final String label;
  const JobType(this.value, this.label);

  static JobType fromJson(String? value) {
    switch (value) {
      case 'temp':
        return JobType.temp;
      case 'side':
        return JobType.side;
      case 'informal_full_time':
        return JobType.informalFullTime;
      case 'part_time':
      default:
        return JobType.partTime;
    }
  }

  String toJson() => value;
}

enum PayPeriod {
  hour('hour', '/ hour'),
  day('day', '/ day'),
  week('week', '/ week'),
  month('month', '/ month'),
  project('project', '/ project');

  final String value;
  final String label;
  const PayPeriod(this.value, this.label);

  static PayPeriod fromJson(String? value) {
    switch (value) {
      case 'hour':
        return PayPeriod.hour;
      case 'day':
        return PayPeriod.day;
      case 'week':
        return PayPeriod.week;
      case 'project':
        return PayPeriod.project;
      case 'month':
      default:
        return PayPeriod.month;
    }
  }

  String toJson() => value;
}

enum JobStatus {
  open('open'),
  filled('filled'),
  closed('closed');

  final String value;
  const JobStatus(this.value);

  static JobStatus fromJson(String? value) {
    switch (value) {
      case 'filled':
        return JobStatus.filled;
      case 'closed':
        return JobStatus.closed;
      case 'open':
      default:
        return JobStatus.open;
    }
  }

  String toJson() => value;
}

enum DocumentType {
  nationalIdFront('national_id_front', 'National ID Front'),
  nationalIdBack('national_id_back', 'National ID Back'),
  criminalRecord('criminal_record', 'Criminal Record');

  final String value;
  final String label;
  const DocumentType(this.value, this.label);

  static DocumentType fromJson(String? value) {
    switch (value) {
      case 'national_id_back':
        return DocumentType.nationalIdBack;
      case 'criminal_record':
        return DocumentType.criminalRecord;
      case 'national_id_front':
      default:
        return DocumentType.nationalIdFront;
    }
  }

  String toJson() => value;
}

enum DocumentStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected');

  final String value;
  const DocumentStatus(this.value);

  static DocumentStatus fromJson(String? value) {
    switch (value) {
      case 'approved':
        return DocumentStatus.approved;
      case 'rejected':
        return DocumentStatus.rejected;
      case 'pending':
      default:
        return DocumentStatus.pending;
    }
  }

  String toJson() => value;
}

enum ApplicationStatus {
  applied('applied'),
  accepted('accepted'),
  rejected('rejected'),
  withdrawn('withdrawn'),
  completed('completed');

  final String value;
  const ApplicationStatus(this.value);

  static ApplicationStatus fromJson(String? value) {
    switch (value) {
      case 'accepted':
        return ApplicationStatus.accepted;
      case 'rejected':
        return ApplicationStatus.rejected;
      case 'withdrawn':
        return ApplicationStatus.withdrawn;
      case 'completed':
        return ApplicationStatus.completed;
      case 'applied':
      default:
        return ApplicationStatus.applied;
    }
  }

  String toJson() => value;
}
