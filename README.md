# Ujian Praktikum Pemrograman Mobile — Kelas Kedua (Set B)

## Identitas Mahasiswa
- **Nama Lengkap:** Muhammad Ali Akbar
- **NIM:** 20240801218
- **Kategori NIM:** Genap (3 Digit Terakhir: `#218`)
- **Kelas:** Kelas Kedua (KH002)
- **Paket Soal Set B:** Paket 1 — Peminjaman Alat Laboratorium (*Lab Equipment Lending*)

---

## Ketentuan NIM Genap yang Diterapkan
- **Identitas UI (AppBar):** Judul berakhiran `(#218)` → `Lab Equipment Lending (#218)` / `Peminjaman Alat Lab (#218)`
- **Layout Tampilan Data:** `ListView.builder` dengan `Card` ber-border ungu (`Colors.deepPurple`)
- **Pola Navigasi Utama:** `BottomNavigationBar` + `Navigator.push` / `Navigator.pushReplacement` (5 halaman inti)
- **Thematic Design:** Tema utama Ungu (`Colors.deepPurple` / `Colors.purple`) + Switch Light Mode / Dark Mode di AppBar
- **Bahasa Default (i18n):** Bahasa Inggris (`en`) dengan pengubah bahasa `EN` / `ID` menggunakan `AppLocalizations` (`app_en.arb` & `app_id.arb`)
- **Data Uji Input (POST):** Mencantumkan NIM `20240801218` pada kolom catatan/deskripsi
- **Database Persisten:** Local Storage JSON (`lab_loans.json` menggunakan `path_provider`) dengan alur sinkronisasi dari REST API (`https://jsonplaceholder.typicode.com/albums?_limit=5`)
- **Location Based Service (LBS):** Pengambilan titik koordinat lokasi lab menggunakan `geolocator` dengan fallback koordinat kampus (`-6.1754, 106.8272`)

---

## 5 Halaman Inti Aplikasi
1. **Splash / Onboarding Screen** — Menampilkan identitas NIM `20240801218` & tombol masuk sistem
2. **Daftar Peminjaman Alat** — `ListView` ber-`Card` dengan status Dipinjam/Dikembalikan & tombol hapus (`DELETE`)
3. **Form Pinjam Alat Baru** — Input Nama Alat, Nama Peminjam, Catatan (dengan NIM), validasi form, tombol ambil koordinat LBS, dan kirim `POST`
4. **Detail Peminjaman** — Menampilkan detail alat, peminjam, catatan, koordinat lab, serta tombol ubah status Dipinjam / Dikembalikan
5. **Statistik & Pengaturan** — Rekap jumlah Dipinjam vs Dikembalikan, profil mahasiswa, dan tombol ubah bahasa `EN` / `ID`

---

## Screenshot Aplikasi
*(Tambahkan file screenshot ke folder `screenshots/` lalu pastikan nama filenya sesuai)*

- **1. Halaman Splash / Onboarding:** `![Splash](screenshots/01_splash.png)`
- **2. Halaman Utama (Light Mode & EN):** `![Home Light](screenshots/02_home_light_en.png)`
- **3. Halaman Utama (Dark Mode & ID):** `![Home Dark](screenshots/03_home_dark_id.png)`
- **4. Halaman Form Pinjam Alat Baru (LBS):** `![Form](screenshots/04_borrow_form.png)`
- **5. Halaman Detail Peminjaman:** `![Detail](screenshots/05_detail.png)`
- **6. Halaman Statistik & Pengaturan:** `![Stats](screenshots/06_stats_settings.png)`

---

## Hasil Pengujian (`flutter test`)
*(Sertakan screenshot output terminal `flutter test` di sini)*

```text
00:02 +3: All tests passed!
```

---

## Build & Rilis APK
Perintah build APK release:
```bash
flutter build apk --release
```
File output: `build/app/outputs/flutter-apk/app-release.apk` (salin ke folder `release/app-release.apk` atau unggah ke GitHub Releases).
