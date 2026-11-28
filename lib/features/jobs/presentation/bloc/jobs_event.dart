import 'package:equatable/equatable.dart';

abstract class JobsEvent extends Equatable {
  const JobsEvent();

  @override
  List<Object?> get props => [];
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
