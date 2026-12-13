/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A community water-supply status report.
abstract class WaterReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WaterReport._({
    this.id,
    required this.locality,
    this.landmark,
    required this.status,
    this.description,
    required this.createdAt,
  });

  factory WaterReport({
    int? id,
    required String locality,
    String? landmark,
    required String status,
    String? description,
    required DateTime createdAt,
  }) = _WaterReportImpl;

  factory WaterReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return WaterReport(
      id: jsonSerialization['id'] as int?,
      locality: jsonSerialization['locality'] as String,
      landmark: jsonSerialization['landmark'] as String?,
      status: jsonSerialization['status'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Name of the locality or neighborhood (required).
  String locality;

  /// Optional nearby landmark.
  String? landmark;

  /// Water status: Available, No Water, Low Pressure, Dirty Water, or Leakage.
  String status;

  /// Optional short description of the issue.
  String? description;

  /// UTC timestamp when the report was submitted.
  DateTime createdAt;

  /// Returns a shallow copy of this [WaterReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WaterReport copyWith({
    int? id,
    String? locality,
    String? landmark,
    String? status,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WaterReport',
      if (id != null) 'id': id,
      'locality': locality,
      if (landmark != null) 'landmark': landmark,
      'status': status,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WaterReport',
      if (id != null) 'id': id,
      'locality': locality,
      if (landmark != null) 'landmark': landmark,
      'status': status,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WaterReportImpl extends WaterReport {
  _WaterReportImpl({
    int? id,
    required String locality,
    String? landmark,
    required String status,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         locality: locality,
         landmark: landmark,
         status: status,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [WaterReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WaterReport copyWith({
    Object? id = _Undefined,
    String? locality,
    Object? landmark = _Undefined,
    String? status,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return WaterReport(
      id: id is int? ? id : this.id,
      locality: locality ?? this.locality,
      landmark: landmark is String? ? landmark : this.landmark,
      status: status ?? this.status,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
