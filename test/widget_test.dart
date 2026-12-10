import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_praktikum/main.dart';
import 'package:tugas_praktikum/models/lab_loan.dart';
import 'package:tugas_praktikum/utils/loan_helper.dart';

void main() {
  group('Paket 1 Set B - NIM 20240801218 Tests', () {
    // 1. Unit Test Model (LabLoan.fromJson)
    test('1. Unit Test Model LabLoan.fromJson', () {
      final json = {
        'userId': 2,
        'id': 1,
        'title': 'Oscilloscope Digital Tektronix',
      };

      final loan = LabLoan.fromJson(json);

      expect(loan.id, 1);
      expect(loan.equipmentName, 'Oscilloscope Digital Tektronix');
      expect(loan.borrowerName, 'Mahasiswa Lab 2');
      expect(loan.isReturned, false);
      expect(loan.latitude, 0.0);
      expect(loan.longitude, 0.0);
    });

    // 2. Unit Test Logika Status Pengembalian & Perhitungan
    test('2. Unit Test Logika Status Pengembalian (Dipinjam vs Dikembalikan)', () {
      final loan1 = LabLoan(
        id: 1,
        equipmentName: 'Router Mikrotik',
        borrowerName: 'Mahasiswa 1',
        isReturned: false,
        latitude: -6.1754,
        longitude: 106.8272,
      );
      final loan2 = LabLoan(
        id: 2,
        equipmentName: 'Proyektor Epson',
        borrowerName: 'Mahasiswa 2',
        isReturned: false,
        latitude: -6.1754,
        longitude: 106.8272,
      );

      final updatedLoan1 = LoanHelper.toggleReturnStatus(loan1);
      expect(updatedLoan1.isReturned, true);

      final list = [updatedLoan1, loan2];
      expect(LoanHelper.countReturned(list), 1);
      expect(LoanHelper.countBorrowed(list), 1);
    });

    // 3. Widget Test Antarmuka (AppBar #218 & Tombol Ajukan Peminjaman)
    testWidgets(
      '3. Widget Test Antarmuka (AppBar #218 & Tombol Borrow Item)',
      (WidgetTester tester) async {
        final dummyLoans = [
          LabLoan(
            id: 1,
            equipmentName: 'Router Mikrotik RB750',
            borrowerName: 'Mahasiswa Lab 1',
            notes: 'NIM 20240801218',
            isReturned: false,
            latitude: -6.1754,
            longitude: 106.8272,
          ),
        ];

        await tester.pumpWidget(
          LabLendingApp(
            skipSplashForTest: true,
            initialTestLoans: dummyLoans,
          ),
        );
        await tester.pumpAndSettle();

        // Verifikasi judul AppBar memuat format (#218) (NIM Genap default English)
        expect(find.text('Lab Equipment Lending (#218)'), findsOneWidget);

        // Verifikasi keberadaan tombol ajukan peminjaman (Borrow Item) pada halaman utama
        expect(find.widgetWithText(ElevatedButton, 'Borrow Item'), findsOneWidget);

        // Verifikasi layout ListView untuk NIM Genap
        expect(find.byType(ListView), findsOneWidget);
        expect(find.byType(BottomNavigationBar), findsOneWidget);
      },
    );
  });
}
