// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lab Equipment Lending';

  @override
  String get borrowItem => 'Borrow Item';

  @override
  String get delete => 'Delete';

  @override
  String get equipmentName => 'Equipment Name';

  @override
  String get borrowerName => 'Borrower Name';

  @override
  String get notes => 'Notes / Description';

  @override
  String get loanStatus => 'Loan Status';

  @override
  String get borrowed => 'Borrowed';

  @override
  String get returned => 'Returned';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterEquipmentName => 'Enter equipment name';

  @override
  String get enterBorrowerName => 'Enter borrower name';

  @override
  String get enterNotes => 'Enter notes (Include NIM 20240801218)';

  @override
  String get getLabLocation => 'Get Lab Coordinates (LBS)';

  @override
  String get submitLoan => 'Submit Loan';

  @override
  String get loanList => 'Equipment Loans';

  @override
  String get statsAndSettings => 'Stats & Settings';

  @override
  String get loanDetail => 'Loan Detail';

  @override
  String get toggleStatus => 'Change Status (Borrowed / Returned)';

  @override
  String get language => 'Language';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get enterSystem => 'Enter Lab Lending System';

  @override
  String get emptyFieldError => 'This field cannot be empty';
}
