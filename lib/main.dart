import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

import 'models/lab_loan.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'services/location_service.dart';
import 'utils/loan_helper.dart';

void main() {
  runApp(const LabLendingApp());
}

class LabLendingApp extends StatefulWidget {
  final List<LabLoan>? initialTestLoans;
  final bool skipSplashForTest;

  const LabLendingApp({
    super.key,
    this.initialTestLoans,
    this.skipSplashForTest = false,
  });

  @override
  State<LabLendingApp> createState() => _LabLendingAppState();
}

class _LabLendingAppState extends State<LabLendingApp> {
  // NIM Genap (20240801218) -> Default Bahasa Inggris ('en')
  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.light;

  void _changeLanguage(Locale newLocale) {
    setState(() {
      _locale = newLocale;
    });
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab Equipment Lending (#218)',
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('id'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Tema Utama NIM Genap: Deep Purple / Purple
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.dark,
        ),
      ),
      home: widget.skipSplashForTest
          ? MainNavigationScreen(
              onToggleTheme: _toggleTheme,
              onChangeLanguage: _changeLanguage,
              initialTestLoans: widget.initialTestLoans,
            )
          : SplashScreen(
              onToggleTheme: _toggleTheme,
              onChangeLanguage: _changeLanguage,
            ),
    );
  }
}

// ============================================================================
// HALAMAN 1: SPLASH / ONBOARDING
// ============================================================================
class SplashScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ValueChanged<Locale> onChangeLanguage;

  const SplashScreen({
    super.key,
    required this.onToggleTheme,
    required this.onChangeLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade800, Colors.purple.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.biotech, size: 96, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              '${l10n.appTitle} (#218)',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'NIM: 20240801218 (Genap - Paket 1 Set B)',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MainNavigationScreen(
                      onToggleTheme: onToggleTheme,
                      onChangeLanguage: onChangeLanguage,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.login),
              label: Text(
                l10n.enterSystem,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// MAIN NAVIGATION (BOTTOM NAVIGATION BAR UNTUK NIM GENAP)
// ============================================================================
class MainNavigationScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ValueChanged<Locale> onChangeLanguage;
  final List<LabLoan>? initialTestLoans;

  const MainNavigationScreen({
    super.key,
    required this.onToggleTheme,
    required this.onChangeLanguage,
    this.initialTestLoans,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  List<LabLoan> _loans = [];
  bool _isLoading = true;

  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  @override
  void initState() {
    super.initState();
    if (widget.initialTestLoans != null) {
      _loans = List.from(widget.initialTestLoans!);
      _isLoading = false;
    } else {
      _loadAndSyncLoans();
    }
  }

  Future<void> _loadAndSyncLoans() async {
    setState(() => _isLoading = true);
    try {
      final localLoans = await _storageService.readLoans();
      if (localLoans.isNotEmpty) {
        setState(() {
          _loans = localLoans;
          _isLoading = false;
        });
      } else {
        final apiLoans = await _apiService.fetchInitialLoans();
        await _storageService.writeLoans(apiLoans);
        setState(() {
          _loans = apiLoans;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading data: $e')),
        );
      }
    }
  }

  Future<void> _addNewLoan(LabLoan newLoan) async {
    setState(() => _isLoading = true);
    try {
      await _apiService.createLoan(newLoan);
      final updated = [newLoan, ..._loans];
      await _storageService.writeLoans(updated);
      setState(() {
        _loans = updated;
        _selectedIndex = 0;
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Peminjaman berhasil ditambahkan!')),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal mengirim POST: $e')),
        );
      }
    }
  }

  Future<void> _toggleLoanStatus(int id) async {
    final index = _loans.indexWhere((element) => element.id == id);
    if (index == -1) return;

    final updatedItem = LoanHelper.toggleReturnStatus(_loans[index]);
    final updatedList = List<LabLoan>.from(_loans);
    updatedList[index] = updatedItem;

    await _storageService.writeLoans(updatedList);
    setState(() {
      _loans = updatedList;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Status pengembalian diperbarui')),
      );
    }
  }

  Future<void> _deleteLoan(int id) async {
    setState(() => _isLoading = true);
    try {
      await _apiService.deleteLoan(id);
      final updatedList = _loans.where((e) => e.id != id).toList();
      await _storageService.writeLoans(updatedList);
      setState(() {
        _loans = updatedList;
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data peminjaman dihapus')),
        );
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menghapus: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final currentLocale = Localizations.localeOf(context);

    final List<Widget> pages = [
      // Halaman 2: Daftar Peminjaman
      LoanListScreen(
        loans: _loans,
        isLoading: _isLoading,
        onDelete: _deleteLoan,
        onToggleStatus: _toggleLoanStatus,
        onNavigateToAdd: () => setState(() => _selectedIndex = 1),
      ),
      // Halaman 3: Form Pinjam Alat Baru
      BorrowFormScreen(
        onSubmitLoan: _addNewLoan,
        nextId: _loans.isEmpty
            ? 1
            : (_loans.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1),
      ),
      // Halaman 5: Statistik & Pengaturan
      StatsSettingsScreen(
        loans: _loans,
        currentLocale: currentLocale,
        onChangeLanguage: widget.onChangeLanguage,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.appTitle} (#218)'),
        actions: [
          Row(
            children: [
              const Icon(Icons.light_mode, size: 18),
              Switch(
                value: isDarkMode,
                onChanged: (_) => widget.onToggleTheme(),
                activeThumbColor: Colors.purpleAccent,
              ),
              const Icon(Icons.dark_mode, size: 18),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.list_alt),
            label: l10n.loanList,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.add_circle_outline),
            label: l10n.borrowItem,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bar_chart),
            label: l10n.statsAndSettings,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// HALAMAN 2: DAFTAR PEMINJAMAN ALAT (LISTVIEW + CARD BER-BORDER UNTUK NIM GENAP)
// ============================================================================
class LoanListScreen extends StatelessWidget {
  final List<LabLoan> loans;
  final bool isLoading;
  final Future<void> Function(int id) onDelete;
  final Future<void> Function(int id) onToggleStatus;
  final VoidCallback onNavigateToAdd;

  const LoanListScreen({
    super.key,
    required this.loans,
    required this.isLoading,
    required this.onDelete,
    required this.onToggleStatus,
    required this.onNavigateToAdd,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onNavigateToAdd,
              icon: const Icon(Icons.add),
              label: Text(l10n.borrowItem),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: loans.length,
            itemBuilder: (context, index) {
              final loan = loans[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.deepPurple.shade300,
                    width: 1.5,
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: Colors.deepPurple.shade100,
                    child: const Icon(Icons.router, color: Colors.deepPurple),
                  ),
                  title: Text(
                    loan.equipmentName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${l10n.borrowerName}: ${loan.borrowerName}'),
                      if (loan.notes.isNotEmpty)
                        Text(
                          '${l10n.notes}: ${loan.notes}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: loan.isReturned
                              ? Colors.green.withValues(alpha: 0.15)
                              : Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          loan.isReturned ? l10n.returned : l10n.borrowed,
                          style: TextStyle(
                            color:
                                loan.isReturned ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    tooltip: l10n.delete,
                    onPressed: () => onDelete(loan.id),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoanDetailScreen(
                          loan: loan,
                          onToggleStatus: () => onToggleStatus(loan.id),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// HALAMAN 3: FORM PINJAM ALAT BARU (LBS + VALIDASI + NIM DI CATATAN)
// ============================================================================
class BorrowFormScreen extends StatefulWidget {
  final Future<void> Function(LabLoan) onSubmitLoan;
  final int nextId;

  const BorrowFormScreen({
    super.key,
    required this.onSubmitLoan,
    required this.nextId,
  });

  @override
  State<BorrowFormScreen> createState() => _BorrowFormScreenState();
}

class _BorrowFormScreenState extends State<BorrowFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _equipmentController = TextEditingController();
  final _borrowerController = TextEditingController();
  final _notesController =
      TextEditingController(text: 'Peminjaman Praktikum - NIM 20240801218');

  double _latitude = LocationService.fallbackLat;
  double _longitude = LocationService.fallbackLng;
  bool _isGettingLocation = false;

  final LocationService _locationService = LocationService();

  Future<void> _fetchLocation() async {
    setState(() => _isGettingLocation = true);
    final coords = await _locationService.getCurrentCoordinates();
    setState(() {
      _latitude = coords['latitude']!;
      _longitude = coords['longitude']!;
      _isGettingLocation = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Koordinat Lab: $_latitude, $_longitude')),
      );
    }
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      final newLoan = LabLoan(
        id: widget.nextId,
        equipmentName: _equipmentController.text.trim(),
        borrowerName: _borrowerController.text.trim(),
        notes: _notesController.text.trim(),
        isReturned: false,
        latitude: _latitude,
        longitude: _longitude,
      );
      widget.onSubmitLoan(newLoan);
      _equipmentController.clear();
      _borrowerController.clear();
    }
  }

  @override
  void dispose() {
    _equipmentController.dispose();
    _borrowerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.borrowItem,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _equipmentController,
              decoration: InputDecoration(
                labelText: l10n.equipmentName,
                hintText: l10n.enterEquipmentName,
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.emptyFieldError : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _borrowerController,
              decoration: InputDecoration(
                labelText: l10n.borrowerName,
                hintText: l10n.enterBorrowerName,
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.emptyFieldError : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesController,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.notes,
                hintText: l10n.enterNotes,
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.emptyFieldError : null,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _isGettingLocation ? null : _fetchLocation,
              icon: _isGettingLocation
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.location_on),
              label: Text(l10n.getLabLocation),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.location}: $_latitude, $_longitude',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _handleSubmit,
              child: Text(l10n.submitLoan),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// HALAMAN 4: DETAIL PEMINJAMAN & UBAH STATUS
// ============================================================================
class LoanDetailScreen extends StatefulWidget {
  final LabLoan loan;
  final Future<void> Function() onToggleStatus;

  const LoanDetailScreen({
    super.key,
    required this.loan,
    required this.onToggleStatus,
  });

  @override
  State<LoanDetailScreen> createState() => _LoanDetailScreenState();
}

class _LoanDetailScreenState extends State<LoanDetailScreen> {
  late bool _isReturned;

  @override
  void initState() {
    super.initState();
    _isReturned = widget.loan.isReturned;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.loanDetail} (#218)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.deepPurple.shade300, width: 1.5),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.loan.equipmentName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Divider(height: 24),
                Text('${l10n.borrowerName}: ${widget.loan.borrowerName}'),
                const SizedBox(height: 8),
                Text(
                  '${l10n.notes}: ${widget.loan.notes.isEmpty ? "-" : widget.loan.notes}',
                ),
                const SizedBox(height: 8),
                Text(
                  '${l10n.location}: ${widget.loan.latitude}, ${widget.loan.longitude}',
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('${l10n.loanStatus}: '),
                    Chip(
                      label: Text(_isReturned ? l10n.returned : l10n.borrowed),
                      backgroundColor: _isReturned
                          ? Colors.green.withValues(alpha: 0.2)
                          : Colors.orange.withValues(alpha: 0.2),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      await widget.onToggleStatus();
                      setState(() {
                        _isReturned = !_isReturned;
                      });
                    },
                    icon: const Icon(Icons.swap_horiz),
                    label: Text(l10n.toggleStatus),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// HALAMAN 5: STATISTIK & PENGATURAN (i18n ID/EN + PROFIL NIM)
// ============================================================================
class StatsSettingsScreen extends StatelessWidget {
  final List<LabLoan> loans;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLanguage;

  const StatsSettingsScreen({
    super.key,
    required this.loans,
    required this.currentLocale,
    required this.onChangeLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final borrowedCount = LoanHelper.countBorrowed(loans);
    final returnedCount = LoanHelper.countReturned(loans);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.studentProfile,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(),
                const Text('Nama: Muhammad Ali Akbar'),
                const Text('NIM: 20240801218'),
                const Text('Kategori NIM: Genap (#218)'),
                const Text('Paket Soal: Paket 1 (Set B) - Lab Equipment Lending'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Card(
                color: Colors.orange.withValues(alpha: 0.15),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        '$borrowedCount',
                        style: const TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      Text(l10n.borrowed),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Card(
                color: Colors.green.withValues(alpha: 0.15),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        '$returnedCount',
                        style: const TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      Text(l10n.returned),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.language, color: Colors.deepPurple),
            title: Text(l10n.language),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'en', label: Text('EN')),
                ButtonSegment(value: 'id', label: Text('ID')),
              ],
              selected: {currentLocale.languageCode},
              onSelectionChanged: (selection) {
                onChangeLanguage(Locale(selection.first));
              },
            ),
          ),
        ),
      ],
    );
  }
}