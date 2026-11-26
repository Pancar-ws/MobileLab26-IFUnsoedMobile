import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsi_cuaca_app/models/weather_code_helper.dart';
import 'package:responsi_cuaca_app/models/weather_model.dart';
import 'package:responsi_cuaca_app/theme/app_colors.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentWeather currentWeather;

  const CurrentWeatherCard({
    super.key,
    required this.currentWeather,
  });

  @override
  Widget build(BuildContext context) {
    final condition =
        WeatherCodeHelper.getCondition(currentWeather.weatherCode);
    String nowFormatted;
    try {
      nowFormatted =
          DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(DateTime.now());
    } catch (_) {
      nowFormatted = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.heroWeatherGradient,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.primaryNeon.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNeon.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tanggal Hari Ini
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                nowFormatted,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt, size: 14, color: AppColors.primaryCyan),
                    SizedBox(width: 4),
                    Text(
                      'REALTIME',
                      style: TextStyle(
                        color: AppColors.primaryCyan,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Baris Utama: Suhu Besar & Ikon Cuaca
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentWeather.temperature.toStringAsFixed(1),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -2,
                          height: 1,
                        ),
                      ),
                      const Text(
                        '°C',
                        style: TextStyle(
                          color: AppColors.primaryNeon,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    condition.description,
                    style: TextStyle(
                      color: condition.accentColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              // Ikon Cuaca dengan Glow
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: condition.accentColor.withValues(alpha: 0.12),
                  border: Border.all(
                    color: condition.accentColor.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
                child: Icon(
                  condition.icon,
                  size: 60,
                  color: condition.accentColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),
          const Divider(color: AppColors.borderSubtle, thickness: 1),
          const SizedBox(height: 8),

          // Suhu yang Dirasakan
          Row(
            children: [
              const Icon(
                Icons.thermostat_rounded,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                'Terasa seperti ${currentWeather.apparentTemperature.toStringAsFixed(1)}°C',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
