import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class JobsEvent extends Equatable {
  const JobsEvent();

  @override
  List<Object?> get props => [];
}

class MyJobsFetched extends JobsEvent {
  final JobStatus? status;
  final int page;

  const MyJobsFetched({this.status, this.page = 1});

  @override
  List<Object?> get props => [status, page];
}

class JobsFetched extends JobsEvent {
  final String? search;

  const JobsFetched({this.search});

  @override
  List<Object?> get props => [search];
}

class JobsRefreshed extends JobsEvent {
  final String? search;

  const JobsRefreshed({this.search});

  @override
  List<Object?> get props => [search];
}

class JobCreateRequested extends JobsEvent {
  final String title;
  final String description;
  final String location;
  final JobType jobType;
  final double payMin;
  final double payMax;
  final PayPeriod payPeriod;
  final int positionsCount;
  final DateTime startDate;
  final DateTime? endDate;
  final List<String> skillIds;

  const JobCreateRequested({
    required this.title,
    required this.description,
    required this.location,
    required this.jobType,
    required this.payMin,
    required this.payMax,
    required this.payPeriod,
    required this.positionsCount,
    required this.startDate,
    this.endDate,
    required this.skillIds,
  });

  @override
  List<Object?> get props => [
        title,
        description,
        location,
        jobType,
        payMin,
        payMax,
        payPeriod,
        positionsCount,
        startDate,
        endDate,
        skillIds,
      ];
}

class JobSkillsFetched extends JobsEvent {
  final String? category;

  const JobSkillsFetched({this.category});

  @override
  List<Object?> get props => [category];
}
