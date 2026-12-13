import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given WaterReport endpoint', (sessionBuilder, endpoints) {
    test(
      'when submitting a valid report then it is persisted with trimmed fields',
      () async {
        final created = await endpoints.waterReport.submitReport(
          sessionBuilder,
          locality: '  Indiranagar  ',
          landmark: '  Near Metro Station ',
          status: 'Low Pressure',
          description: '  Water pressure dropped since morning.  ',
        );

        expect(created.id, isNotNull);
        expect(created.locality, 'Indiranagar');
        expect(created.landmark, 'Near Metro Station');
        expect(created.status, 'Low Pressure');
        expect(created.description, 'Water pressure dropped since morning.');
        expect(created.createdAt, isNotNull);
      },
    );

    test(
      'when submitting blank optional fields then landmark and description are null',
      () async {
        final created = await endpoints.waterReport.submitReport(
          sessionBuilder,
          locality: 'Koramangala',
          landmark: '   ',
          status: 'Available',
          description: '',
        );

        expect(created.locality, 'Koramangala');
        expect(created.landmark, isNull);
        expect(created.description, isNull);
      },
    );

    test(
      'when submitting empty locality then ArgumentError is thrown',
      () async {
        await expectLater(
          () => endpoints.waterReport.submitReport(
            sessionBuilder,
            locality: '   ',
            status: 'No Water',
          ),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'when submitting invalid status then ArgumentError is thrown',
      () async {
        await expectLater(
          () => endpoints.waterReport.submitReport(
            sessionBuilder,
            locality: 'Jayanagar',
            status: 'Unknown Status',
          ),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'when fetching recent reports then newest reports appear first',
      () async {
        final first = await endpoints.waterReport.submitReport(
          sessionBuilder,
          locality: 'First Locality',
          status: 'Available',
        );
        final second = await endpoints.waterReport.submitReport(
          sessionBuilder,
          locality: 'Second Locality',
          status: 'No Water',
        );
        final third = await endpoints.waterReport.submitReport(
          sessionBuilder,
          locality: 'Third Locality',
          status: 'Leakage',
        );

        final reports = await endpoints.waterReport.getRecentReports(
          sessionBuilder,
          limit: 10,
        );

        expect(reports.length, greaterThanOrEqualTo(3));
        expect(reports[0].id, third.id);
        expect(reports[1].id, second.id);
        expect(reports[2].id, first.id);
      },
    );
  });
}
