import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

class CreateJobRequest extends Equatable {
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

  const CreateJobRequest({
    required this.title,
    required this.description,
    required this.location,
    required this.jobType,
    required this.payMin,
    required this.payMax,
    required this.payPeriod,
    this.positionsCount = 1,
    required this.startDate,
    this.endDate,
    required this.skillIds,
  });

  static String formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title.trim(),
      'description': description.trim(),
      'location': location.trim(),
      'jobType': jobType.toJson(),
      'payMin': payMin,
      'payMax': payMax,
      'payPeriod': payPeriod.toJson(),
      'positionsCount': positionsCount,
      'startDate': formatDate(startDate),
      'endDate': endDate != null ? formatDate(endDate!) : null,
      'skillIds': skillIds,
    };
  }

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
