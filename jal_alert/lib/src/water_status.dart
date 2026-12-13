import 'package:material_ui/material_ui.dart';

/// Supported water-supply status options matching backend validation.
class WaterStatusOption {
  const WaterStatusOption({
    required this.label,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Color backgroundColor;
}

const List<WaterStatusOption> waterStatusOptions = [
  WaterStatusOption(
    label: 'Available',
    icon: Icons.water_drop_rounded,
    color: Color(0xFF0277BD),
    backgroundColor: Color(0xFFE1F5FE),
  ),
  WaterStatusOption(
    label: 'No Water',
    icon: Icons.water_drop_outlined,
    color: Color(0xFFC62828),
    backgroundColor: Color(0xFFFFEBEE),
  ),
  WaterStatusOption(
    label: 'Low Pressure',
    icon: Icons.speed_rounded,
    color: Color(0xFFEF6C00),
    backgroundColor: Color(0xFFFFF3E0),
  ),
  WaterStatusOption(
    label: 'Dirty Water',
    icon: Icons.warning_amber_rounded,
    color: Color(0xFF6D4C41),
    backgroundColor: Color(0xFFEFEBE9),
  ),
  WaterStatusOption(
    label: 'Leakage',
    icon: Icons.plumbing_rounded,
    color: Color(0xFF00838F),
    backgroundColor: Color(0xFFE0F7FA),
  ),
];

WaterStatusOption waterStatusStyle(String status) {
  for (final option in waterStatusOptions) {
    if (option.label == status) return option;
  }
  return const WaterStatusOption(
    label: 'Update',
    icon: Icons.water_drop_rounded,
    color: Color(0xFF0277BD),
    backgroundColor: Color(0xFFE1F5FE),
  );
}

/// Formats a [DateTime] into a readable local date and time string.
String formatReportTimestamp(DateTime timestamp) {
  final local = timestamp.toLocal();
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final month = months[local.month - 1];
  final day = local.day;
  final year = local.year;
  final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour >= 12 ? 'PM' : 'AM';
  return '$month $day, $year · $hour12:$minute $period';
}
