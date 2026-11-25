import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:responsi_cuaca_app/models/location_model.dart';

class StorageService {
  static const String _keyFavorites = 'favorite_locations';
  static const String _keyLastLocation = 'last_selected_location';
  static const String _keySearchHistory = 'search_history';

  // Menyimpan lokasi terakhir yang dipilih
  Future<void> saveLastLocation(LocationModel location) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(location.toJson());
    await prefs.setString(_keyLastLocation, jsonStr);
  }

  // Mengambil lokasi terakhir yang dipilih
  Future<LocationModel?> getLastLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyLastLocation);
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      final map = jsonDecode(jsonStr) as Map<String, dynamic>;
      return LocationModel.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  // Mengambil daftar lokasi favorit
  Future<List<LocationModel>> getFavoriteLocations() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyFavorites) ?? [];
    return list.map((item) {
      final map = jsonDecode(item) as Map<String, dynamic>;
      return LocationModel.fromJson(map);
    }).toList();
  }

  // Menambah / menghapus lokasi favorit (Toggle)
  Future<bool> toggleFavorite(LocationModel location) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyFavorites) ?? [];

    int existingIndex = -1;
    for (int i = 0; i < list.length; i++) {
      final map = jsonDecode(list[i]) as Map<String, dynamic>;
      if (map['name'] == location.name &&
          (map['latitude'] as num).toDouble() == location.latitude &&
          (map['longitude'] as num).toDouble() == location.longitude) {
        existingIndex = i;
        break;
      }
    }

    bool isNowFavorited;
    if (existingIndex >= 0) {
      list.removeAt(existingIndex);
      isNowFavorited = false;
    } else {
      list.add(jsonEncode(location.toJson()));
      isNowFavorited = true;
    }

    await prefs.setStringList(_keyFavorites, list);
    return isNowFavorited;
  }

  // Cek apakah lokasi ini favorit
  Future<bool> isFavorite(LocationModel location) async {
    final favorites = await getFavoriteLocations();
    return favorites.any((fav) =>
        fav.name == location.name &&
        fav.latitude == location.latitude &&
        fav.longitude == location.longitude);
  }

  // Simpan riwayat pencarian
  Future<void> addSearchHistory(String query) async {
    if (query.trim().isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_keySearchHistory) ?? [];
    history.remove(query);
    history.insert(0, query);
    if (history.length > 5) history.removeLast(); // Maksimal 5 riwayat
    await prefs.setStringList(_keySearchHistory, history);
  }

  Future<List<String>> getSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keySearchHistory) ?? [];
  }
}
