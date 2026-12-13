import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jal_alert/main.dart';
import 'package:jal_alert/src/water_report_service.dart';
import 'package:jal_alert_client/jal_alert_client.dart';

class _FakeWaterReportRepository implements WaterReportRepository {
  _FakeWaterReportRepository({
    List<WaterReport>? initialReports,
    this.shouldFailFetch = false,
  }) : _reports = List<WaterReport>.from(initialReports ?? const []);

  final List<WaterReport> _reports;
  bool shouldFailFetch;
  int _nextId = 100;

  @override
  Future<List<WaterReport>> getRecentReports({int limit = 50}) async {
    if (shouldFailFetch) {
      throw Exception('Backend unavailable');
    }
    return _reports.take(limit).toList();
  }

  @override
  Future<WaterReport> submitReport({
    required String locality,
    String? landmark,
    required String status,
    String? description,
  }) async {
    final created = WaterReport(
      id: _nextId++,
      locality: locality,
      landmark: landmark,
      status: status,
      description: description,
      createdAt: DateTime(2026, 12, 13, 14, 30),
    );
    _reports.insert(0, created);
    return created;
  }
}

void main() {
  testWidgets('Shows empty state when there are no water reports', (
    tester,
  ) async {
    final repo = _FakeWaterReportRepository();
    await tester.pumpWidget(JalAlertApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('JalAlert'), findsOneWidget);
    expect(find.text('No water updates yet'), findsOneWidget);
    expect(find.text('Report Water Issue'), findsOneWidget);
  });

  testWidgets('Shows error state and retries when backend is unavailable', (
    tester,
  ) async {
    final repo = _FakeWaterReportRepository(shouldFailFetch: true);
    await tester.pumpWidget(JalAlertApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('Connection Unavailable'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    repo.shouldFailFetch = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('No water updates yet'), findsOneWidget);
  });

  testWidgets('Opens Report Details when tapping a report card', (
    tester,
  ) async {
    final repo = _FakeWaterReportRepository(
      initialReports: [
        WaterReport(
          id: 1,
          locality: 'Indiranagar',
          landmark: 'Near Metro Station',
          status: 'Low Pressure',
          description: 'Slow flow since 7 AM.',
          createdAt: DateTime(2026, 12, 13, 9, 15),
        ),
      ],
    );

    await tester.pumpWidget(JalAlertApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('Indiranagar'), findsOneWidget);
    expect(find.text('Low Pressure'), findsOneWidget);

    await tester.tap(find.text('Indiranagar'));
    await tester.pumpAndSettle();

    expect(find.text('Report Details'), findsOneWidget);
    expect(find.text('Near Metro Station'), findsOneWidget);
    expect(find.text('Slow flow since 7 AM.'), findsOneWidget);
  });

  testWidgets('Validates locality and submits a new water report', (
    tester,
  ) async {
    final repo = _FakeWaterReportRepository();
    await tester.pumpWidget(JalAlertApp(repository: repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Report Issue'));
    await tester.pumpAndSettle();

    expect(find.text('Report Water Issue'), findsOneWidget);

    // Submit without locality -> validation error
    await tester.tap(find.text('Submit Report'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a locality name.'), findsOneWidget);

    // Fill out form and select status
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Locality Name *'),
      'Jayanagar 4th Block',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Landmark (Optional)'),
      'Near Complex',
    );
    await tester.tap(find.text('No Water'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Short Description (Optional)'),
      'Supply stopped this morning.',
    );

    await tester.tap(find.text('Submit Report'));
    await tester.pumpAndSettle();

    expect(find.text('Jayanagar 4th Block'), findsOneWidget);
    expect(find.text('No Water'), findsOneWidget);
  });
}
