import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsi_cuaca_app/models/weather_code_helper.dart';
import 'package:responsi_cuaca_app/models/weather_model.dart';
import 'package:responsi_cuaca_app/theme/app_colors.dart';

class DailyForecastWidget extends StatelessWidget {
  final List<DailyForecast> dailyList;

  const DailyForecastWidget({
    super.key,
    required this.dailyList,
  });

  @override
  Widget build(BuildContext context) {
    if (dailyList.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.calendar_month_rounded,
                  size: 16, color: AppColors.primaryNeon),
              SizedBox(width: 8),
              Text(
                'PRAKIRAAN 7 HARI KE DEPAN',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dailyList.length,
            separatorBuilder: (context, index) => const Divider(
              color: AppColors.dividerColor,
              indent: 16,
              endIndent: 16,
            ),
            itemBuilder: (context, index) {
              final item = dailyList[index];
              final condition =
                  WeatherCodeHelper.getCondition(item.weatherCode);

              // Tentukan label hari
              String dayLabel;
              if (index == 0) {
                dayLabel = 'Hari Ini';
              } else if (index == 1) {
                dayLabel = 'Besok';
              } else {
                try {
                  dayLabel = DateFormat('EEEE', 'id_ID').format(item.date);
                } catch (_) {
                  dayLabel = DateFormat('EEEE').format(item.date);
                }
              }
              String dateLabel;
              try {
                dateLabel = DateFormat('d MMM', 'id_ID').format(item.date);
              } catch (_) {
                dateLabel = DateFormat('d MMM').format(item.date);
              }

              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    // Label Hari & Tanggal
                    SizedBox(
                      width: 100,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dayLabel,
                            style: TextStyle(
                              color: index == 0
                                  ? AppColors.primaryNeon
                                  : AppColors.textPrimary,
                              fontWeight: index == 0
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            dateLabel,
                            style: const TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Ikon Cuaca
                    Icon(
                      condition.icon,
                      color: condition.accentColor,
                      size: 24,
                    ),
                    const SizedBox(width: 10),

                    // Peluang Hujan (Precipitation Probability Max)
                    SizedBox(
                      width: 60,
                      child: Row(
                        children: [
                          const Icon(Icons.water_drop,
                              size: 13, color: AppColors.primaryCyan),
                          const SizedBox(width: 2),
                          Text(
                            '${item.precipitationProbability}%',
                            style: const TextStyle(
                              color: AppColors.primaryCyan,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Rentang Suhu: Min - Max
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${item.minTemp.round()}°',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.primaryNeon,
                                AppColors.accentCoral,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        Text(
                          '${item.maxTemp.round()}°',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
