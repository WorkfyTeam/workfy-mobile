import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/generated/l10n.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';

class JobEntity extends Equatable {
  final String id;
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
  final JobStatus status;
  final String businessName;
  final List<SkillEntity> skills;
  final int applicationsCount;
  final DateTime createdAt;

  const JobEntity({
    required this.id,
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
    required this.status,
    required this.businessName,
    required this.skills,
    required this.applicationsCount,
    required this.createdAt,
  });

  String salaryText(S l10n) {
    final period = payPeriod.label(l10n);
    if (payMin == payMax) {
      return '${payMin.toStringAsFixed(0)} EGP $period';
    }
    return '${payMin.toStringAsFixed(0)} - ${payMax.toStringAsFixed(0)} EGP $period';
  }

  // Method A: ISO 8601 date part only (YYYY-MM-DD)
  String get startDateIso => startDate.toIso8601String().split('T').first;
  String? get endDateIso => endDate?.toIso8601String().split('T').first;

  // Method B: Manual formatting with padding
  String get startDateCustom {
    final year = startDate.year;
    final month = startDate.month;
    final day = startDate.day.toString().padLeft(2, '0');

    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return '$day ${months[month - 1]}, $year'; // e.g. "25 May, 2005"
  }

  String get endDateCustom {
    final year = endDate?.year;
    final month = endDate?.month;
    final day = endDate?.day.toString().padLeft(2, '0');

    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    final date = endDate != null ? '$day ${months[month! - 1]}, $year' : "";
    return date; // e.g. "25 May, 2005"
  }

  @override
  List<Object?> get props => [
    id,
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
    status,
    businessName,
    skills,
    applicationsCount,
    createdAt,
  ];
}
