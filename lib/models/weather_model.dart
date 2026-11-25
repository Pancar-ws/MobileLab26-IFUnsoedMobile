class WeatherModel {
  final CurrentWeather current;
  final List<DailyForecast> daily;
  final String timezone;

  WeatherModel({
    required this.current,
    required this.daily,
    required this.timezone,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final currentJson = json['current'] as Map<String, dynamic>? ?? {};
    final dailyJson = json['daily'] as Map<String, dynamic>? ?? {};

    // Parse list harian
    final times = (dailyJson['time'] as List<dynamic>? ?? []).cast<String>();
    final weatherCodes =
        (dailyJson['weather_code'] as List<dynamic>? ?? []).cast<num>();
    final maxTemps =
        (dailyJson['temperature_2m_max'] as List<dynamic>? ?? []).cast<num>();
    final minTemps =
        (dailyJson['temperature_2m_min'] as List<dynamic>? ?? []).cast<num>();
    final rainProbs =
        (dailyJson['precipitation_probability_max'] as List<dynamic>? ?? [])
            .cast<num>();

    final List<DailyForecast> dailyList = [];
    final count = times.length;
    for (int i = 0; i < count; i++) {
      dailyList.add(
        DailyForecast(
          date: DateTime.tryParse(times[i]) ?? DateTime.now(),
          weatherCode: i < weatherCodes.length ? weatherCodes[i].toInt() : 0,
          maxTemp: i < maxTemps.length ? maxTemps[i].toDouble() : 0.0,
          minTemp: i < minTemps.length ? minTemps[i].toDouble() : 0.0,
          precipitationProbability:
              i < rainProbs.length ? rainProbs[i].toInt() : 0,
        ),
      );
    }

    return WeatherModel(
      timezone: json['timezone'] as String? ?? 'auto',
      current: CurrentWeather.fromJson(currentJson),
      daily: dailyList,
    );
  }
}

class CurrentWeather {
  final double temperature; // current.temperature_2m
  final int relativeHumidity; // current.relative_humidity_2m
  final double apparentTemperature; // current.apparent_temperature
  final double precipitation; // current.precipitation
  final int weatherCode; // current.weather_code
  final double windSpeed; // current.wind_speed_10m
  final String time;

  CurrentWeather({
    required this.temperature,
    required this.relativeHumidity,
    required this.apparentTemperature,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed,
    required this.time,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: (json['temperature_2m'] as num? ?? 0.0).toDouble(),
      relativeHumidity: (json['relative_humidity_2m'] as num? ?? 0).toInt(),
      apparentTemperature:
          (json['apparent_temperature'] as num? ?? 0.0).toDouble(),
      precipitation: (json['precipitation'] as num? ?? 0.0).toDouble(),
      weatherCode: (json['weather_code'] as num? ?? 0).toInt(),
      windSpeed: (json['wind_speed_10m'] as num? ?? 0.0).toDouble(),
      time: json['time'] as String? ?? '',
    );
  }
}

class DailyForecast {
  final DateTime date;
  final int weatherCode;
  final double maxTemp;
  final double minTemp;
  final int precipitationProbability;

  DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
    required this.precipitationProbability,
  });
}
