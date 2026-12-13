import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Allowed water status values for community reports.
const Set<String> allowedWaterStatuses = {
  'Available',
  'No Water',
  'Low Pressure',
  'Dirty Water',
  'Leakage',
};

/// Endpoint for submitting and fetching community water-supply reports.
class WaterReportEndpoint extends Endpoint {
  static const int _maxLocalityLength = 120;
  static const int _maxLandmarkLength = 120;
  static const int _maxDescriptionLength = 500;
  static const int _defaultLimit = 50;
  static const int _maxLimit = 100;

  /// Validates and stores a new [WaterReport] in the database.
  Future<WaterReport> submitReport(
    Session session, {
    required String locality,
    String? landmark,
    required String status,
    String? description,
  }) async {
    final normalizedLocality = locality.trim();
    if (normalizedLocality.isEmpty) {
      throw ArgumentError.value(
        locality,
        'locality',
        'Locality name is required.',
      );
    }
    if (normalizedLocality.length > _maxLocalityLength) {
      throw ArgumentError.value(
        locality,
        'locality',
        'Locality name must be $_maxLocalityLength characters or fewer.',
      );
    }

    final normalizedStatus = status.trim();
    if (!allowedWaterStatuses.contains(normalizedStatus)) {
      throw ArgumentError.value(
        status,
        'status',
        'Invalid water status. Must be one of: ${allowedWaterStatuses.join(', ')}.',
      );
    }

    final normalizedLandmark = _normalizeOptional(
      landmark,
      fieldName: 'landmark',
      maxLength: _maxLandmarkLength,
    );
    final normalizedDescription = _normalizeOptional(
      description,
      fieldName: 'description',
      maxLength: _maxDescriptionLength,
    );

    final report = WaterReport(
      locality: normalizedLocality,
      landmark: normalizedLandmark,
      status: normalizedStatus,
      description: normalizedDescription,
      createdAt: DateTime.now().toUtc(),
    );

    return WaterReport.db.insertRow(session, report);
  }

  /// Fetches recent [WaterReport] entries ordered newest first.
  Future<List<WaterReport>> getRecentReports(
    Session session, {
    int limit = _defaultLimit,
  }) async {
    final safeLimit = limit.clamp(1, _maxLimit);
    return WaterReport.db.find(
      session,
      orderByList: (t) => [
        t.createdAt.desc(),
        t.id.desc(),
      ],
      limit: safeLimit,
    );
  }

  String? _normalizeOptional(
    String? value, {
    required String fieldName,
    required int maxLength,
  }) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxLength) {
      throw ArgumentError.value(
        value,
        fieldName,
        '$fieldName must be $maxLength characters or fewer.',
      );
    }
    return trimmed;
  }
}
