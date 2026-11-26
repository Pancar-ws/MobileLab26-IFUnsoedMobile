# Cyber Weather App - Responsi Pemrograman Mobile (Flutter)

Aplikasi pemantau cuaca modern berbasis **Flutter** dan **Open-Meteo REST API** dengan tema **Modern Dark Slate / Cyber Weather**. Aplikasi ini dibangun menggunakan arsitektur **Model-View-ViewModel (MVVM)**, state management **Provider**, serta penyimpanan lokal menggunakan **SharedPreferences**.

---

## 📱 Fitur Utama Aplikasi

1. **Weather / Home Screen:**
   - Menampilkan lokasi terpilih (nama kota, provinsi/daerah, dan negara).
   - Suhu saat ini (*realtime*) dalam satuan Celcius (°C).
   - Kondisi cuaca terkini dengan ikon dinamis dan deskripsi Bahasa Indonesia berdasarkan standar kode WMO Open-Meteo.
   - Kartu metrik cuaca lengkap:
     - **Kelembapan udara** (`relative_humidity_2m` %)
     - **Kecepatan angin** (`wind_speed_10m` km/j)
     - **Curah hujan** (`precipitation` mm)
     - **Suhu yang dirasakan** (*apparent temperature* °C)
   - **Prakiraan cuaca 7 hari ke depan** (*daily forecast*): Suhu minimum, suhu maksimum, dan peluang terjadinya hujan (`precipitation_probability_max` %).
   - Fitur *Pull-to-Refresh* untuk memperbarui data cuaca terkini secara instan.
   - Tombol toggle **Favorit (Bintang)** untuk menyimpan/menghapus kota dari daftar favorit.

2. **Search / Location Screen:**
   - Kolom pencarian interaktif yang terhubung langsung ke **Open-Meteo Geocoding API**.
   - Menampilkan daftar hasil pencarian kota secara akurat.
   - Mengetuk kota langsung mengubah lokasi aktif dan menampilkan data cuacanya di Home Screen.
   - **Daftar Lokasi Favorit:** Tersimpan permanen di memori lokal (*Local Storage*) dan dapat diakses dengan cepat.
   - **Riwayat Pencarian:** Menampilkan daftar kata kunci pencarian terakhir dalam bentuk *action chips*.

3. **Error & State Handling:**
   - Menangani kondisi **Loading** dengan animasi indikator modern.
   - Menangani kondisi **Error Jaringan / Offline** dengan pesan informatif dan tombol *Coba Lagi*.
   - Menangani kondisi **Kota Tidak Ditemukan** saat melakukan pencarian.

---

## 🏛️ Arsitektur Aplikasi (Model-View-ViewModel / MVVM)

Aplikasi dirancang secara modular dan memisahkan tanggung jawab kode (*Separation of Concerns*):

```text
lib/
├── main.dart                      # Entry point, inisialisasi tema & Provider
├── models/                        # [MODEL] Representasi data & parsing JSON
│   ├── location_model.dart        # Model data geocoding lokasi kota
│   ├── weather_model.dart         # Model data cuaca terkini & prakiraan harian
│   └── weather_code_helper.dart   # Converter kode WMO ke teks & ikon cuaca
├── services/                      # [SERVICE] Komunikasi jaringan & penyimpanan
│   ├── weather_api_service.dart   # HTTP Client untuk REST API Open-Meteo
│   └── storage_service.dart       # Penyimpanan SharedPreferences (favorit & riwayat)
├── viewmodels/                    # [VIEWMODEL] Logika bisnis & pengelola State
│   └── weather_viewmodel.dart     # ChangeNotifier yang menghubungkan View dan Service
├── views/                         # [VIEW] Antarmuka pengguna (UI)
│   ├── home_screen.dart           # Layar utama informasi cuaca
│   ├── search_screen.dart         # Layar pencarian lokasi & daftar favorit
│   └── widgets/                   # Komponen UI modular
│       ├── current_weather_card.dart
│       ├── weather_metrics_grid.dart
│       └── daily_forecast_widget.dart
└── theme/                         # [DESIGN SYSTEM]
    ├── app_colors.dart            # Palet warna Modern Dark Slate & Cyber Neon
    └── app_theme.dart             # Konfigurasi ThemeData Material 3
```

---

## 🌐 Integrasi API Open-Meteo

Aplikasi mengonsumsi dua endpoint resmi tanpa memerlukan API Key:

1. **Weather Forecast API:**
   ```text
   GET https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max&timezone=auto
   ```
2. **Geocoding API:**
   ```text
   GET https://geocoding-api.open-meteo.com/v1/search?name={nama_kota}&count=10&language=id&format=json
   ```

---

## 💾 Penerapan Local Storage

Menggunakan package **`shared_preferences`**:
* **Kota Terakhir (`last_selected_location`):** Menyimpan koordinat kota yang terakhir dilihat sehingga saat aplikasi ditutup dan dibuka kembali, cuaca kota tersebut langsung termuat otomatis.
* **Kota Favorit (`favorite_locations`):** Menyimpan daftar objek kota favorit dalam format JSON string list.
* **Riwayat Pencarian (`search_history`):** Menyimpan hingga 5 riwayat query pencarian terakhir.

---

## 🚀 Cara Menjalankan Aplikasi

1. **Buka Proyek di Android Studio:**
   - Buka Android Studio, pilih **Open** dan arahkan ke folder proyek ini.
2. **Jalankan Aplikasi:**
   - Pilih perangkat target (**Android Emulator** atau **HP Android Fisik** dengan USB Debugging aktif).
   - Klik tombol **Run (Play ▶️)** di Android Studio, atau jalankan perintah:
     ```bash
     flutter run
     ```

---

## 📸 Tangkapan Layar Aplikasi (Screenshots)

| Home Screen (Cuaca Terkini) | 7-Day Forecast & Metrik | Search & Lokasi Favorit |
| :---: | :---: | :---: |
| <img src="screenshots/home.jpeg" width="240" alt="Home Screen" /> | <img src="screenshots/forecast.jpeg" width="240" alt="Forecast & Metrik" /> | <img src="screenshots/search.jpeg" width="240" alt="Search Screen" /> |
