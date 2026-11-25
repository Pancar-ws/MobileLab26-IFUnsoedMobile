class LocationModel {
  final int? id;
  final String name;
  final double latitude;
  final double longitude;
  final String? country;
  final String? admin1; // Provinsi / Daerah administratif

  LocationModel({
    this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.country,
    this.admin1,
  });

  // Teks lengkap tampilan lokasi, misal: "Purwokerto, Jawa Tengah, Indonesia"
  String get fullLocationText {
    final parts = [name, admin1, country].where((p) => p != null && p.isNotEmpty);
    return parts.join(', ');
  }

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] as int?,
      name: json['name'] as String? ?? 'Lokasi Tidak Diketahui',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      country: json['country'] as String?,
      admin1: json['admin1'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'country': country,
      'admin1': admin1,
    };
  }

  // Default initial location: Purwokerto (lokasi kampus Unsoed)
  factory LocationModel.defaultLocation() {
    return LocationModel(
      id: 1630789,
      name: 'Purwokerto',
      latitude: -7.4244,
      longitude: 109.2303,
      country: 'Indonesia',
      admin1: 'Jawa Tengah',
    );
  }
}
