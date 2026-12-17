# Pendaftaran Kegiatan Kampus - Modul 4 PPBL

Project Flutter untuk formulir pendaftaran, detail kegiatan, chat lokal,
lokasi dan statistik pendaftar. Package/NIM pada project asli dipertahankan.

## Menjalankan di Windows (VS Code)

1. Ekstrak ZIP.
2. Di VS Code, pilih File > Open Folder dan buka folder
   `form_pendaftaran_707012400104` yang langsung berisi `pubspec.yaml`.
3. Buka Terminal > New Terminal. Pastikan prompt terminal berada di folder
   tersebut, bukan folder induknya.
4. Jalankan perintah berikut satu per satu:

   ```powershell
   flutter --version
   flutter clean
   flutter pub get
   flutter analyze
   flutter test
   flutter run -d chrome
   ```

   Cara ini tidak membutuhkan HP atau emulator.
   Flutter 3.35/Dart 3.9 merupakan minimum deklarasi dependensi kode;
   project asal dibuat dengan Flutter 3.47/Dart 3.13.3. Dependensi yang
   tersedia akan dipilih oleh pub get sesuai SDK. Untuk Android/iOS,
   gunakan Flutter yang kompatibel dengan konfigurasi native asli.

5. Jika masih terdapat garis merah setelah pub get berhasil, tekan
   Ctrl+Shift+P, pilih Dart: Restart Analysis Server (atau Developer:
   Reload Window). Periksa tab Problems (Ctrl+Shift+M) untuk pesan kesalahan
   yang sebenarnya. Tidak perlu login GitHub Copilot untuk menjalankan Flutter.

## Peta

Google Maps membutuhkan API key dan akses layanan Maps yang valid. Karena
project asli hanya berisi placeholder key, secara default halaman Peta
menampilkan lokasi/koordinat dan URL Google Maps yang dapat disalin.
Fitur GoogleMap tetap tersedia.

Untuk mengaktifkannya:
- Web: di web/index.html ganti YOUR_WEB_API_KEY dengan key milik sendiri
  dan aktifkan tag script Google Maps (hapus komentar di sekelilingnya).
- Android: ganti placeholder com.google.android.geo.API_KEY di
  android/app/src/main/AndroidManifest.xml.
- iOS: ganti placeholder GMSServices.provideAPIKey di ios/Runner/AppDelegate.swift.
- Jalankan kembali dengan flag, contoh:
  ```powershell
  flutter run -d chrome --dart-define=ENABLE_GOOGLE_MAPS=true
  ```
Jangan commit key yang tidak dibatasi. Google Maps tidak didukung oleh plugin
pada Windows desktop/Linux, tetapi aplikasi dapat dibuka melalui Chrome.

## Perbaikan

- Konsistensi nama callback route, penambahan widget MyApp, dan widget test yang
  sesuai dengan aplikasi.
- Tombol submit formulir menghitung kelengkapan pada setiap perubahan input.
- Data pendaftar disalin sebelum proses async dan input/reset dinonaktifkan
  sewaktu proses kirim; formulir dapat di-scroll dan dikosongkan setelah submit.
- Controller chat dibersihkan ketika halaman dilepas.
- Grafik memiliki skala nonnol saat belum ada data.
- Rentang SDK/dependensi diperlonggar, konfigurasi analyzer disederhanakan,
  dan alokasi heap Gradle dikurangi.
- Peta tanpa API key menampilkan informasi lokasi, bukan GoogleMap yang
  akan gagal dimuat.

Data pendaftar dan chat tetap tersimpan dalam memori (sesuai project asli).
