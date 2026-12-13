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
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../water_reports/water_report_endpoint.dart' as _in43i9bo;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'waterReport': _in43i9bo.WaterReportEndpoint()
        ..initialize(
          server,
          'waterReport',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['waterReport'] = _is.EndpointConnector(
      name: 'waterReport',
      endpoint: endpoints['waterReport']!,
      methodConnectors: {
        'submitReport': _is.MethodConnector(
          name: 'submitReport',
          params: {
            'locality': _is.ParameterDescription(
              name: 'locality',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'landmark': _is.ParameterDescription(
              name: 'landmark',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['waterReport'] as _in43i9bo.WaterReportEndpoint)
                      .submitReport(
                        session,
                        locality: params['locality'],
                        landmark: params['landmark'],
                        status: params['status'],
                        description: params['description'],
                      ),
        ),
        'getRecentReports': _is.MethodConnector(
          name: 'getRecentReports',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['waterReport'] as _in43i9bo.WaterReportEndpoint)
                      .getRecentReports(
                        session,
                        limit: params['limit'],
                      ),
        ),
      },
    );
  }
}
