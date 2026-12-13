import 'package:jal_alert_client/jal_alert_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Default Serverpod backend URL; override at build/run time with
/// `--dart-define=SERVER_URL=https://your-server.serverpod.space/`.
const String defaultServerUrl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'https://jal-alert.api.serverpod.space/',
);

/// Abstraction for fetching and submitting community water reports.
abstract class WaterReportRepository {
  Future<List<WaterReport>> getRecentReports({int limit = 50});

  Future<WaterReport> submitReport({
    required String locality,
    String? landmark,
    required String status,
    String? description,
  });
}

/// Serverpod-backed implementation of [WaterReportRepository].
class ServerpodWaterReportRepository implements WaterReportRepository {
  ServerpodWaterReportRepository({String? serverUrl})
    : _client = Client(_normalizeServerUrl(serverUrl ?? defaultServerUrl))
        ..connectivityMonitor = FlutterConnectivityMonitor();

  final Client _client;

  static String _normalizeServerUrl(String url) {
    final trimmed = url.trim();
    return trimmed.endsWith('/') ? trimmed : '$trimmed/';
  }

  @override
  Future<List<WaterReport>> getRecentReports({int limit = 50}) {
    return _client.waterReport.getRecentReports(limit: limit);
  }

  @override
  Future<WaterReport> submitReport({
    required String locality,
    String? landmark,
    required String status,
    String? description,
  }) {
    return _client.waterReport.submitReport(
      locality: locality,
      landmark: landmark,
      status: status,
      description: description,
    );
  }
}
