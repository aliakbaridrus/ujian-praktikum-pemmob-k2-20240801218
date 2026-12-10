# Ujian Praktikum Pemrograman Mobile — Kelas Kedua (Set B)

## Identitas Mahasiswa
- **Nama Lengkap:** Muhammad Ali Akbar
- **NIM:** 20240801218
- **Kategori NIM:** Genap (3 Digit Terakhir: `#218`)
- **Kelas:** Kelas Kedua (KH002)
- **Dosen Pembimbing:** Bayu Sulistiyanto Ipung Sutejo, S.Kom., M.Kom
- **Paket Soal Set B:** Paket 1 — Peminjaman Alat Laboratorium (*Lab Equipment Lending*)

---

## Ketentuan NIM Genap (`#218`) yang Diterapkan
1. **Identitas UI (AppBar):** Judul berakhiran `(#218)` → `Lab Equipment Lending (#218)` (EN) dan `Peminjaman Alat Lab (#218)` (ID).
2. **Layout Tampilan Data:** `ListView.builder` dengan `Card` ber-border ungu (`Colors.deepPurple.shade300`).
3. **Pola Navigasi Utama:** `BottomNavigationBar` + `Navigator.push` / `Navigator.pushReplacement` untuk 5 halaman inti.
4. **Thematic Design:** Tema utama bernuansa Ungu (`Colors.deepPurple` / `Colors.purple`) + tombol Switch **Light Mode / Dark Mode** pada AppBar.
5. **Bahasa Default (i18n):** Bahasa awal **Bahasa Inggris (`en`)** dengan pengubah bahasa **EN / ID** menggunakan `AppLocalizations` (`app_en.arb` & `app_id.arb`).
6. **Data Uji Input (POST):** Mencantumkan NIM `20240801218` pada kolom `Notes / Description`.
7. **Database Persisten:** Local Storage JSON (`lab_loans.json` menggunakan `path_provider`) dengan sinkronisasi awal dari REST API (`https://jsonplaceholder.typicode.com/albums?_limit=5`).
8. **Location Based Service (LBS):** Pengambilan koordinat lokasi lab menggunakan package `geolocator` dengan fallback koordinat kampus (`-6.1754, 106.8272`).

---

## Screenshot 5 Halaman Inti Aplikasi

### 1. Halaman Splash / Onboarding Screen
![Splash Screen](screenshots/01_splash.png)

### 2. Halaman Utama Daftar Peminjaman Alat
**Light Mode & Bahasa Inggris (Default NIM Genap):**
![Daftar Peminjaman Light Mode EN](screenshots/02_home_light_en.png)

**Dark Mode & Bahasa Indonesia:**
![Daftar Peminjaman Dark Mode ID](screenshots/03_home_dark_id.png)

### 3. Halaman Form Pinjam Alat Baru (POST + NIM + LBS)
![Form Borrow Item](screenshots/04_borrow_form.png)

### 4. Halaman Detail Peminjaman & Ubah Status
**Status Awal (`Borrowed`):**
![Detail Borrowed](screenshots/05_detail_borrowed.png)

**Setelah Ubah Status (`Dikembalikan` / `Returned`):**
![Detail Returned](screenshots/06_detail_returned.png)

### 5. Halaman Statistik & Pengaturan (Profil Mahasiswa + Pengubah Bahasa EN/ID)
**Bahasa Inggris (`EN`):**
![Statistik EN](screenshots/07_stats_en.png)

**Bahasa Indonesia (`ID`):**
![Statistik ID](screenshots/08_stats_id.png)

---

## Hasil Pengujian (`flutter analyze` & `flutter test`)

```text
Analyzing tugas_praktikum...
No issues found!

00:00 +0: loading C:/CODING/Belajar android/tugas_pemrograman_mobile/tugas_praktikum/test/widget_test.dart
00:00 +0: Paket 1 Set B - NIM 20240801218 Tests 1. Unit Test Model LabLoan.fromJson
00:00 +1: Paket 1 Set B - NIM 20240801218 Tests 2. Unit Test Logika Status Pengembalian (Dipinjam vs Dikembalikan)
00:00 +2: Paket 1 Set B - NIM 20240801218 Tests 3. Widget Test Antarmuka (AppBar #218 & Tombol Borrow Item)
00:03 +3: All tests passed!
```

---

## Build & Rilis APK (`app-release.apk`)
Aplikasi telah di-build dalam mode release menggunakan perintah:
```bash
flutter build apk --release
```
File APK hasil build tersedia pada folder [`release/app-release.apk`](release/app-release.apk) (ukuran ~50.1 MB).
