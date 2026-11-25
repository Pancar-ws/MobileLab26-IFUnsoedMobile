import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsi_cuaca_app/theme/app_colors.dart';
import 'package:responsi_cuaca_app/viewmodels/weather_viewmodel.dart';
import 'package:responsi_cuaca_app/views/search_screen.dart';
import 'package:responsi_cuaca_app/views/widgets/current_weather_card.dart';
import 'package:responsi_cuaca_app/views/widgets/daily_forecast_widget.dart';
import 'package:responsi_cuaca_app/views/widgets/weather_metrics_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Consumer<WeatherViewModel>(
          builder: (context, vm, child) {
            final loc = vm.currentLocation;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 18,
                      color: AppColors.primaryNeon,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      loc?.name ?? 'Memuat Lokasi...',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                if (loc != null) ...[
                  Text(
                    [loc.admin1, loc.country]
                        .where((s) => s != null && s.isNotEmpty)
                        .join(', '),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        actions: [
          Consumer<WeatherViewModel>(
            builder: (context, vm, child) {
              return IconButton(
                tooltip: 'Simpan ke Favorit',
                icon: Icon(
                  vm.isCurrentFavorite
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  color: vm.isCurrentFavorite
                      ? AppColors.accentAmber
                      : AppColors.textSecondary,
                  size: 26,
                ),
                onPressed: () {
                  vm.toggleFavorite();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: const Duration(seconds: 2),
                      backgroundColor: AppColors.surfaceCard,
                      content: Text(
                        vm.isCurrentFavorite
                            ? 'Dihapus dari kota favorit'
                            : 'Disimpan ke kota favorit ⭐',
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          IconButton(
            tooltip: 'Cari Kota',
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: const Icon(
                Icons.search_rounded,
                size: 20,
                color: AppColors.primaryNeon,
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<WeatherViewModel>(
        builder: (context, vm, child) {
          // Status 1: Loading Cuaca
          if (vm.isLoadingWeather) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: AppColors.primaryNeon,
                    strokeWidth: 3,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Menghubungkan ke Satelit Open-Meteo...',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }

          // Status 2: Terjadi Error Jaringan / Permintaan Gagal
          if (vm.hasWeatherError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.accentCoral.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accentCoral.withValues(alpha: 0.3),
                        ),
                      ),
                      child: const Icon(
                        Icons.cloud_off_rounded,
                        size: 48,
                        color: AppColors.accentCoral,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Gagal Memuat Data Cuaca',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      vm.errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Coba Lagi'),
                      onPressed: () {
                        if (vm.currentLocation != null) {
                          vm.fetchWeatherForLocation(vm.currentLocation!);
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          // Status 3: Data Berhasil Dimuat
          final weather = vm.weatherData;
          if (weather == null) {
            return const Center(child: Text('Tidak ada data cuaca.'));
          }

          return RefreshIndicator(
            color: AppColors.primaryNeon,
            backgroundColor: AppColors.surfaceCard,
            onRefresh: () async {
              if (vm.currentLocation != null) {
                await vm.fetchWeatherForLocation(
                  vm.currentLocation!,
                  isRefresh: true,
                );
              }
            },
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              children: [
                // 1. Kartu Cuaca Utama
                CurrentWeatherCard(currentWeather: weather.current),
                const SizedBox(height: 16),

                // 2. Grid Info Cuaca
                WeatherMetricsGrid(currentWeather: weather.current),
                const SizedBox(height: 16),

                // 3. Prakiraan Cuaca 7 Hari ke Depan
                DailyForecastWidget(dailyList: weather.daily),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
