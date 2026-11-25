import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:responsi_cuaca_app/models/location_model.dart';
import 'package:responsi_cuaca_app/models/weather_model.dart';

class WeatherApiService {
  static const String _forecastBaseUrl = 'https://api.open-meteo.com/v1/forecast';
  static const String _geocodingBaseUrl = 'https://geocoding-api.open-meteo.com/v1/search';

  // 1. Mengambil data cuaca berdasarkan koordinat lat & lon
  Future<WeatherModel> fetchWeather({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(
      '$_forecastBaseUrl?'
      'latitude=$latitude&'
      'longitude=$longitude&'
      'current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m&'
      'daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max&'
      'timezone=auto',
    );

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        throw HttpException('Gagal memuat cuaca (Status: ${response.statusCode})');
      }
    } on SocketException {
      throw const SocketException('Tidak dapat terhubung ke internet. Periksa koneksi Anda.');
    } on TimeoutException {
      throw TimeoutException('Koneksi waktu tunggu habis (Request Timeout). Coba lagi.');
    }
  }

  // 2. Pencarian lokasi kota berdasarkan nama menggunakan Geocoding API
  Future<List<LocationModel>> searchLocations(String query) async {
    if (query.trim().isEmpty) return [];

    final uri = Uri.parse(
      '$_geocodingBaseUrl?'
      'name=${Uri.encodeComponent(query.trim())}&'
      'count=10&'
      'language=id&'
      'format=json',
    );

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final results = data['results'] as List<dynamic>?;
        if (results == null || results.isEmpty) {
          return [];
        }
        return results
            .map((item) => LocationModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw HttpException('Gagal mencari lokasi (Status: ${response.statusCode})');
      }
    } on SocketException {
      throw const SocketException('Koneksi internet terputus.');
    } on TimeoutException {
      throw TimeoutException('Pencarian kota memakan waktu terlalu lama.');
    }
  }
}
