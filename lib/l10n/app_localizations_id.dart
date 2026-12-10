// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Peminjaman Alat Lab';

  @override
  String get borrowItem => 'Pinjam Alat';

  @override
  String get delete => 'Hapus';

  @override
  String get equipmentName => 'Nama Alat';

  @override
  String get borrowerName => 'Nama Peminjam';

  @override
  String get notes => 'Catatan / Deskripsi';

  @override
  String get loanStatus => 'Status Peminjaman';

  @override
  String get borrowed => 'Dipinjam';

  @override
  String get returned => 'Dikembalikan';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterEquipmentName => 'Masukkan nama alat';

  @override
  String get enterBorrowerName => 'Masukkan nama peminjam';

  @override
  String get enterNotes => 'Masukkan catatan (Cantumkan NIM 20240801218)';

  @override
  String get getLabLocation => 'Ambil Titik Koordinat Lab (LBS)';

  @override
  String get submitLoan => 'Ajukan Peminjaman';

  @override
  String get loanList => 'Daftar Peminjaman';

  @override
  String get statsAndSettings => 'Statistik & Pengaturan';

  @override
  String get loanDetail => 'Detail Peminjaman';

  @override
  String get toggleStatus => 'Ubah Status (Dipinjam / Dikembalikan)';

  @override
  String get language => 'Bahasa';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get enterSystem => 'Masuk ke Sistem Peminjaman Lab';

  @override
  String get emptyFieldError => 'Kolom ini tidak boleh kosong';
}
