class TechnicianStat {
  final int id;
  final String firstName;
  final String lastName;
  final int assignedThisMonth;
  final int resolvedThisMonth;

  const TechnicianStat({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.assignedThisMonth,
    required this.resolvedThisMonth,
  });

  String get fullName => '$firstName $lastName';

  double get resolutionRate => assignedThisMonth == 0
      ? 0
      : (resolvedThisMonth / assignedThisMonth).clamp(0.0, 1.0);
}