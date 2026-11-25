import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsi_cuaca_app/models/location_model.dart';
import 'package:responsi_cuaca_app/theme/app_colors.dart';
import 'package:responsi_cuaca_app/viewmodels/weather_viewmodel.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String query) {
    if (query.trim().isNotEmpty) {
      context.read<WeatherViewModel>().searchCities(query);
    }
  }

  void _selectLocationAndReturn(LocationModel location) {
    context.read<WeatherViewModel>().selectLocation(location);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari Lokasi'),
      ),
      body: Consumer<WeatherViewModel>(
        builder: (context, vm, child) {
          final isQueryEmpty = _searchController.text.trim().isEmpty;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Input Pencarian
                TextField(
                  controller: _searchController,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _onSearchSubmitted,
                  onChanged: (val) {
                    if (val.trim().length >= 3) {
                      vm.searchCities(val);
                    } else if (val.isEmpty) {
                      vm.clearSearch();
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Ketik nama kota (misal: Jakarta, Surabaya)...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              vm.clearSearch();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 16),

                // Indikator Loading Pencarian
                if (vm.isSearching) ...[
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: CircularProgressIndicator(
                        color: AppColors.primaryNeon,
                      ),
                    ),
                  ),
                ] else if (!isQueryEmpty && vm.searchResults.isNotEmpty) ...[
                  // Hasil Pencarian dari Geocoding API
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'HASIL PENCARIAN',
                      style: TextStyle(
                        color: AppColors.textTertiary,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: vm.searchResults.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final location = vm.searchResults[index];
                        final isFav = vm.favoriteLocations.any(
                          (fav) =>
                              fav.name == location.name &&
                              fav.latitude == location.latitude &&
                              fav.longitude == location.longitude,
                        );

                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.borderSubtle),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: AppColors.surface,
                              child: Icon(
                                Icons.location_on_outlined,
                                color: AppColors.primaryNeon,
                              ),
                            ),
                            title: Text(
                              location.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              [location.admin1, location.country]
                                  .where((s) => s != null && s.isNotEmpty)
                                  .join(', '),
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(
                                isFav
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                color: isFav
                                    ? AppColors.accentAmber
                                    : AppColors.textTertiary,
                              ),
                              onPressed: () => vm.toggleFavorite(location),
                            ),
                            onTap: () => _selectLocationAndReturn(location),
                          ),
                        );
                      },
                    ),
                  ),
                ] else if (!isQueryEmpty &&
                    !vm.isSearching &&
                    vm.searchResults.isEmpty) ...[
                  // Lokasi tidak ditemukan
                  const Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off_rounded,
                              size: 48, color: AppColors.textTertiary),
                          SizedBox(height: 12),
                          Text(
                            'Kota tidak ditemukan',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Periksa kembali ejaan nama kota Anda',
                            style: TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  // Default View: Lokasi Favorit & Riwayat
                  Expanded(
                    child: ListView(
                      children: [
                        // Bagian 1: Lokasi Favorit (SharedPreferences)
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                size: 16, color: AppColors.accentAmber),
                            const SizedBox(width: 6),
                            const Text(
                              'LOKASI FAVORIT TERSIMPAN',
                              style: TextStyle(
                                color: AppColors.textTertiary,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${vm.favoriteLocations.length} Kota',
                              style: const TextStyle(
                                color: AppColors.textTertiary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        if (vm.favoriteLocations.isEmpty) ...[
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.surfaceLight,
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                'Belum ada kota favorit.\nKetuk ikon bintang pada kota untuk menyimpannya.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: vm.favoriteLocations.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final fav = vm.favoriteLocations[index];
                              return Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceCard,
                                  borderRadius: BorderRadius.circular(16),
                                  border:
                                      Border.all(color: AppColors.borderSubtle),
                                ),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.favorite_rounded,
                                    color: AppColors.accentCoral,
                                  ),
                                  title: Text(
                                    fav.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  subtitle: Text(
                                    fav.admin1 ?? fav.country ?? '',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        size: 20,
                                        color: AppColors.textTertiary),
                                    onPressed: () => vm.toggleFavorite(fav),
                                  ),
                                  onTap: () => _selectLocationAndReturn(fav),
                                ),
                              );
                            },
                          ),
                        ],

                        const SizedBox(height: 24),

                        // Bagian 2: Riwayat Pencarian Terakhir
                        if (vm.searchHistory.isNotEmpty) ...[
                          const Row(
                            children: [
                              Icon(Icons.history_rounded,
                                  size: 16, color: AppColors.primaryNeon),
                              SizedBox(width: 6),
                              Text(
                                'RIWAYAT PENCARIAN TERAKHIR',
                                style: TextStyle(
                                  color: AppColors.textTertiary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: vm.searchHistory.map((query) {
                              return ActionChip(
                                label: Text(query),
                                labelStyle: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                ),
                                backgroundColor: AppColors.surfaceCard,
                                side: const BorderSide(
                                    color: AppColors.borderSubtle),
                                onPressed: () {
                                  _searchController.text = query;
                                  vm.searchCities(query);
                                  setState(() {});
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
