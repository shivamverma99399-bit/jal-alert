import 'package:material_ui/material_ui.dart';

import 'src/screens/home_screen.dart';
import 'src/water_report_service.dart';

void main() {
  runApp(const JalAlertApp());
}

/// Root Material 3 application for JalAlert.
class JalAlertApp extends StatelessWidget {
  const JalAlertApp({super.key, this.repository});

  final WaterReportRepository? repository;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0277BD),
      brightness: Brightness.light,
      surface: Colors.white,
    );

    return MaterialApp(
      title: 'JalAlert',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF5FAFF),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: colorScheme.onSurface,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFD6E9F8)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB3D7F2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB3D7F2)),
          ),
        ),
      ),
      home: HomeScreen(
        repository: repository ?? ServerpodWaterReportRepository(),
      ),
    );
  }
}
