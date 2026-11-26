import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:responsi_cuaca_app/theme/app_theme.dart';
import 'package:responsi_cuaca_app/viewmodels/weather_viewmodel.dart';
import 'package:responsi_cuaca_app/views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inisialisasi format tanggal bahasa Indonesia
  await initializeDateFormatting('id_ID', null);
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherViewModel()..initialize(),
      child: MaterialApp(
        title: 'Cyber Weather App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkCyberTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
