import '../../domain/entities/technician_stats.dart';

class TechnicianStatModel {
  final int id;
  final String firstName;
  final String lastName;
  final int assignedThisMonth;
  final int resolvedThisMonth;

  const TechnicianStatModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.assignedThisMonth,
    required this.resolvedThisMonth,
  });

  factory TechnicianStatModel.fromJson(Map<String, dynamic> json) {
    return TechnicianStatModel(
      id: json['id'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      assignedThisMonth: json['assignedThisMonth'] as int,
      resolvedThisMonth: json['resolvedThisMonth'] as int,
    );
  }

  TechnicianStat toEntity() => TechnicianStat(
        id: id,
        firstName: firstName,
        lastName: lastName,
        assignedThisMonth: assignedThisMonth,
        resolvedThisMonth: resolvedThisMonth,
      );
}