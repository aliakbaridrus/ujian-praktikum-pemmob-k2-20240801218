import '../models/lab_loan.dart';

class LoanHelper {
  static LabLoan toggleReturnStatus(LabLoan loan) {
    return loan.copyWith(isReturned: !loan.isReturned);
  }

  static int countBorrowed(List<LabLoan> loans) {
    return loans.where((item) => !item.isReturned).length;
  }

  static int countReturned(List<LabLoan> loans) {
    return loans.where((item) => item.isReturned).length;
  }
}
