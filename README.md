# Aplikasi Jadwal Kegiatan Organisasi

## Anggota Kelompok & Peran
1. [Nama Anda] - UI Designer & Frontend Developer
2. [Nama Teman 1] - Logic & Data Modeling
3. [Nama Teman 2] - Navigation & State Management
4. [Nama Teman 3] - Testing & Documentation

## Deskripsi Singkat
Aplikasi Mobile berbasis Flutter untuk mengelola jadwal kegiatan organisasi. Memungkinkan pengguna untuk melihat daftar kegiatan yang dikelompokkan per hari, melihat detail kegiatan, mendaftarkan peserta baru, dan menambah kegiatan baru secara *in-memory*.

## Diagram Alur Navigasi
1. **Login Screen**: Halaman utama. Input username ('user') dan password ('password').
   - Navigasi: `pushReplacementNamed` -> Daftar Kegiatan Screen.
2. **Daftar Kegiatan Screen**: Menampilkan list/grid kegiatan.
   - Navigasi: `pushNamed` -> Detail Kegiatan Screen (mengirim data `Kegiatan`).
   - Navigasi: `pushNamed` -> Form Pendaftaran Screen (menambah kegiatan baru).
3. **Detail Kegiatan Screen**: Menampilkan rincian kegiatan dan daftar peserta.
   - Navigasi: `pushNamed` -> Form Pendaftaran Screen (menambah peserta baru ke kegiatan tersebut).
4. **Form Pendaftaran Screen**: Input data kegiatan atau peserta.
   - Navigasi: `pop` -> Kembali ke screen sebelumnya sambil mengirim data objek baru.

## Lokasi Implementasi Kriteria Wajib
- **List & Map**: `lib/screens/daftar_kegiatan_screen.dart`
- **Named Route**: `lib/main.dart`
- **Adaptive Layout**: `lib/screens/daftar_kegiatan_screen.dart`
- **Form & Controller**: `lib/screens/login_screen.dart`, `lib/screens/form_pendaftaran_screen.dart`
- **SnackBar & AlertDialog**: `lib/screens/login_screen.dart`, `lib/screens/daftar_kegiatan_screen.dart`, `lib/screens/detail_kegiatan_screen.dart`
- **Custom Widgets**: `lib/widgets/custom_card.dart`, `lib/widgets/custom_button.dart`

## Cara Menjalankan Aplikasi
1. Pastikan Flutter SDK sudah terinstal.
2. Jalankan perintah `flutter pub get` di terminal.
3. Hubungkan perangkat atau jalankan emulator.
4. Jalankan perintah `flutter run`.
