# Maestro Mobile - IF Unsoed Mobile Lab 2026

Repositori ini berisi implementasi praktikum mata kuliah **Pemrograman Mobile** (Informatika Universitas Jenderal Soedirman). Aplikasi dikembangkan secara native menggunakan **Kotlin** dan **Jetpack Compose** dengan menerapkan arsitektur modern **MVVM (Model-View-ViewModel)**.

---

## 📱 Ringkasan Fitur Aplikasi

* **Katalog Produk (`DaftarProdukScreen`):**
  * Integrasi data dinamis dari REST API menggunakan **Retrofit**.
  * Mekanisme *fallback* otomatis ke data lokal (*dummy*) ketika koneksi internet bermasalah.
  * Fitur pencarian produk (*live search*) dan filter berdasarkan kategori.
  * Manajemen status UI (*Loading, Success, Empty*) terkelola melalui **StateFlow** di `DaftarProdukViewModel`.
* **Detail Produk (`DetailProductScreen`):**
  * Menampilkan informasi komprehensif produk (gambar, harga, rating, deskripsi).
* **Hubungi Kami (`HubungiKamiScreen`):**
  * Form feedback dan kontak dengan validasi input.
* **Informasi Dasar (`BasicInfoScreen`):**
  * Profil dan informasi praktikum.

---

## 🛠️ Tech Stack & Library

* **Bahasa:** [Kotlin](https://kotlinlang.org/)
* **UI Toolkit:** [Jetpack Compose (Material 3)](https://developer.android.com/jetpack/compose)
* **Arsitektur:** MVVM (Model-View-ViewModel) + Single Source of Truth
* **State & Asynchronous:** Kotlin Coroutines & `StateFlow`
* **Networking:** 
  * [Retrofit 2](https://square.github.io/retrofit/) & OkHttp3
  * Gson Converter
* **Navigasi:** Jetpack Navigation Compose
* **Build System:** Gradle Kotlin DSL (`build.gradle.kts`)

---

## 📂 Struktur Proyek

Repositori ini disusun menggunakan pendekatan *Clean Package-by-Layer*:

```text
com.example.maestro/
├── data/
│   ├── dummy/                  # Data mock lokal / fallback offline
│   │   └── DummyData.kt
│   └── model/                  # Data class & model DTO
│       ├── Category.kt
│       ├── ContactInfo.kt
│       └── Product.kt
│
├── network/                    # Konfigurasi Retrofit & HTTP Client
│   ├── ApiService.kt           # Definisi endpoint REST API
│   └── RetrofitInstance.kt     # Singleton Retrofit client
│
├── ui/
│   ├── screen/                 # Layar Composable UI
│   │   ├── BasicInfoScreen.kt
│   │   ├── DaftarProdukScreen.kt
│   │   ├── DetailProductScreen.kt
│   │   └── HubungiKamiScreen.kt
│   ├── viewmodel/              # State Management & Business Logic
│   │   └── DaftarProdukViewModel.kt
│   └── theme/                  # Konfigurasi Tema (Color, Type, Theme)
│       ├── Color.kt
│       ├── Theme.kt
│       └── Type.kt
│
├── HomeActivity.kt             # Activity utama & host navigasi
└── MainActivity.kt
```

---

## 📚 Modul & Referensi Praktikum

Modul praktikum tersimpan rapi di direktori [`docs/modules/`](docs/modules/):
* `1_Pemrograman_Mobilerev.pdf` — Pengenalan Bahasa Pemrograman Dart & Dasar Pemrograman Mobile.
* `Pertemuan 5 - Networking & Architecture.pdf` — Panduan implementasi Networking (Retrofit) dan Arsitektur MVVM (ViewModel & StateFlow).

---

## 🚀 Cara Menjalankan Proyek

1. **Clone repositori ini:**
   ```bash
   git clone https://github.com/Pancar-ws/MobileLab26-IFUnsoedMobile.git
   cd MobileLab26-IFUnsoedMobile
   ```
2. **Buka di Android Studio:**
   * Buka Android Studio (disarankan versi Hedgehog / Iguana / Koala atau lebih baru).
   * Pilih **Open** dan arahkan ke folder proyek.
   * Biarkan Gradle melakukan sync dependensi hingga selesai.
3. **Jalankan Aplikasi:**
   * Sambungkan perangkat fisik Android (aktifkan USB Debugging) atau gunakan Android Virtual Device (AVD).
   * Tekan tombol **Run (`Shift + F10`)**.