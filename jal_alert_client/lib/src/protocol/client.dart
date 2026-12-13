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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:jal_alert_client/src/protocol/greetings/greeting.dart'
    as _ixvvu8mu;
import 'package:jal_alert_client/src/protocol/water_reports/water_report.dart'
    as _ir41umj5;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ixvvu8mu.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ixvvu8mu.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Endpoint for submitting and fetching community water-supply reports.
/// {@category Endpoint}
class EndpointWaterReport extends _isc.EndpointRef {
  EndpointWaterReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'waterReport';

  /// Validates and stores a new [WaterReport] in the database.
  _ida.Future<_ir41umj5.WaterReport> submitReport({
    required String locality,
    String? landmark,
    required String status,
    String? description,
  }) => caller.callServerEndpoint<_ir41umj5.WaterReport>(
    'waterReport',
    'submitReport',
    {
      'locality': locality,
      'landmark': landmark,
      'status': status,
      'description': description,
    },
  );

  /// Fetches recent [WaterReport] entries ordered newest first.
  _ida.Future<List<_ir41umj5.WaterReport>> getRecentReports({
    required int limit,
  }) => caller.callServerEndpoint<List<_ir41umj5.WaterReport>>(
    'waterReport',
    'getRecentReports',
    {'limit': limit},
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointWaterReport waterReport = EndpointWaterReport(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'waterReport': waterReport,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
