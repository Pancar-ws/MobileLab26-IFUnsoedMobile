import 'package:flutter/material.dart';
import 'package:responsi_cuaca_app/theme/app_colors.dart';

class WeatherCondition {
  final String description;
  final IconData icon;
  final Color accentColor;

  const WeatherCondition({
    required this.description,
    required this.icon,
    required this.accentColor,
  });
}

class WeatherCodeHelper {
  static WeatherCondition getCondition(int code) {
    switch (code) {
      case 0:
        return const WeatherCondition(
          description: 'Cerah Berawan',
          icon: Icons.wb_sunny_rounded,
          accentColor: AppColors.accentAmber,
        );
      case 1:
        return const WeatherCondition(
          description: 'Sebagian Cerah',
          icon: Icons.wb_sunny_outlined,
          accentColor: AppColors.accentAmber,
        );
      case 2:
        return const WeatherCondition(
          description: 'Cerah Berawan',
          icon: Icons.cloud_outlined,
          accentColor: AppColors.primaryNeon,
        );
      case 3:
        return const WeatherCondition(
          description: 'Mendung / Berawan',
          icon: Icons.cloud_rounded,
          accentColor: AppColors.textSecondary,
        );
      case 45:
      case 48:
        return const WeatherCondition(
          description: 'Berkabut Tebal',
          icon: Icons.foggy,
          accentColor: AppColors.textSecondary,
        );
      case 51:
      case 53:
      case 55:
        return const WeatherCondition(
          description: 'Gerimis Ringan',
          icon: Icons.grain_rounded,
          accentColor: AppColors.primaryCyan,
        );
      case 61:
        return const WeatherCondition(
          description: 'Hujan Ringan',
          icon: Icons.water_drop_outlined,
          accentColor: AppColors.primaryNeon,
        );
      case 63:
        return const WeatherCondition(
          description: 'Hujan Sedang',
          icon: Icons.water_drop_rounded,
          accentColor: AppColors.primaryNeon,
        );
      case 65:
        return const WeatherCondition(
          description: 'Hujan Lebat',
          icon: Icons.umbrella_rounded,
          accentColor: AppColors.accentCoral,
        );
      case 80:
      case 81:
      case 82:
        return const WeatherCondition(
          description: 'Hujan Deras Lokal',
          icon: Icons.beach_access_rounded,
          accentColor: AppColors.primaryNeon,
        );
      case 95:
      case 96:
      case 99:
        return const WeatherCondition(
          description: 'Badai Petir Kilat',
          icon: Icons.thunderstorm_rounded,
          accentColor: AppColors.accentPurple,
        );
      default:
        return const WeatherCondition(
          description: 'Berawan Normal',
          icon: Icons.cloud_queue_rounded,
          accentColor: AppColors.primaryNeon,
        );
    }
  }
}
