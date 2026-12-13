import 'package:material_ui/material_ui.dart';
import 'package:jal_alert_client/jal_alert_client.dart';

import '../water_status.dart';

/// Displays full details of a submitted [WaterReport].
class ReportDetailsScreen extends StatelessWidget {
  const ReportDetailsScreen({super.key, required this.report});

  final WaterReport report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusInfo = waterStatusStyle(report.status);
    final hasLandmark =
        report.landmark != null && report.landmark!.trim().isNotEmpty;
    final hasDescription =
        report.description != null && report.description!.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Report Details')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusInfo.backgroundColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            statusInfo.icon,
                            size: 18,
                            color: statusInfo.color,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            report.status,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: statusInfo.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      report.locality,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 18,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          formatReportTimestamp(report.createdAt),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    _DetailSection(
                      icon: Icons.place_outlined,
                      label: 'Landmark',
                      value: hasLandmark
                          ? report.landmark!
                          : 'No landmark provided',
                      isMuted: !hasLandmark,
                    ),
                    const SizedBox(height: 16),
                    _DetailSection(
                      icon: Icons.notes_rounded,
                      label: 'Description',
                      value: hasDescription
                          ? report.description!
                          : 'No additional description provided',
                      isMuted: !hasDescription,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.icon,
    required this.label,
    required this.value,
    this.isMuted = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: isMuted
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.onSurface,
                  fontStyle: isMuted ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
