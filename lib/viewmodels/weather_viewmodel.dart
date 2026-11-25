import 'package:flutter/material.dart';
import 'package:responsi_cuaca_app/models/location_model.dart';
import 'package:responsi_cuaca_app/models/weather_model.dart';
import 'package:responsi_cuaca_app/services/storage_service.dart';
import 'package:responsi_cuaca_app/services/weather_api_service.dart';

enum ViewState { initial, loading, loaded, error }

class WeatherViewModel extends ChangeNotifier {
  final WeatherApiService _apiService = WeatherApiService();
  final StorageService _storageService = StorageService();

  // State Variables
  ViewState _weatherState = ViewState.initial;
  ViewState _searchState = ViewState.initial;

  LocationModel? _currentLocation;
  WeatherModel? _weatherData;
  String _errorMessage = '';

  List<LocationModel> _searchResults = [];
  List<LocationModel> _favoriteLocations = [];
  List<String> _searchHistory = [];
  bool _isCurrentFavorite = false;

  // Getters
  ViewState get weatherState => _weatherState;
  ViewState get searchState => _searchState;
  LocationModel? get currentLocation => _currentLocation;
  WeatherModel? get weatherData => _weatherData;
  String get errorMessage => _errorMessage;
  List<LocationModel> get searchResults => _searchResults;
  List<LocationModel> get favoriteLocations => _favoriteLocations;
  List<String> get searchHistory => _searchHistory;
  bool get isCurrentFavorite => _isCurrentFavorite;

  bool get isLoadingWeather => _weatherState == ViewState.loading;
  bool get isSearching => _searchState == ViewState.loading;
  bool get hasWeatherError => _weatherState == ViewState.error;

  // Inisialisasi awal saat aplikasi dibuka
  Future<void> initialize() async {
    await loadFavorites();
    await loadSearchHistory();

    // Coba ambil lokasi terakhir dari local storage, jika belum ada pakai default Purwokerto
    final lastLoc = await _storageService.getLastLocation();
    _currentLocation = lastLoc ?? LocationModel.defaultLocation();

    await fetchWeatherForLocation(_currentLocation!);
  }

  // Mengambil cuaca untuk lokasi tertentu
  Future<void> fetchWeatherForLocation(LocationModel location,
      {bool isRefresh = false}) async {
    _currentLocation = location;
    if (!isRefresh) {
      _weatherState = ViewState.loading;
      _errorMessage = '';
      notifyListeners();
    }

    try {
      final weather = await _apiService.fetchWeather(
        latitude: location.latitude,
        longitude: location.longitude,
      );

      _weatherData = weather;
      _weatherState = ViewState.loaded;

      // Simpan sebagai lokasi terakhir & cek status favorit
      await _storageService.saveLastLocation(location);
      _isCurrentFavorite = await _storageService.isFavorite(location);
    } catch (e) {
      _weatherState = ViewState.error;
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
    } finally {
      notifyListeners();
    }
  }

  // Pencarian kota ke Geocoding API
  Future<void> searchCities(String query) async {
    final cleanQuery = query.trim();
    if (cleanQuery.isEmpty) {
      _searchResults = [];
      _searchState = ViewState.initial;
      notifyListeners();
      return;
    }

    _searchState = ViewState.loading;
    notifyListeners();

    try {
      final results = await _apiService.searchLocations(cleanQuery);
      _searchResults = results;
      _searchState = ViewState.loaded;

      // Catat ke riwayat pencarian
      await _storageService.addSearchHistory(cleanQuery);
      await loadSearchHistory();
    } catch (e) {
      _searchState = ViewState.error;
      _searchResults = [];
    } finally {
      notifyListeners();
    }
  }

  // Bersihkan input pencarian
  void clearSearch() {
    _searchResults = [];
    _searchState = ViewState.initial;
    notifyListeners();
  }

  // Muat daftar lokasi favorit dari Local Storage
  Future<void> loadFavorites() async {
    _favoriteLocations = await _storageService.getFavoriteLocations();
    notifyListeners();
  }

  // Muat riwayat pencarian
  Future<void> loadSearchHistory() async {
    _searchHistory = await _storageService.getSearchHistory();
    notifyListeners();
  }

  // Toggle Favorit untuk lokasi saat ini / lokasi mana pun
  Future<void> toggleFavorite([LocationModel? targetLocation]) async {
    final loc = targetLocation ?? _currentLocation;
    if (loc == null) return;

    final isFav = await _storageService.toggleFavorite(loc);
    if (loc.name == _currentLocation?.name) {
      _isCurrentFavorite = isFav;
    }

    await loadFavorites();
  }

  // Memilih kota dari hasil pencarian / favorit
  Future<void> selectLocation(LocationModel location) async {
    clearSearch();
    await fetchWeatherForLocation(location);
  }
}
