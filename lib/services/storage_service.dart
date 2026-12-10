import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import '../models/lab_loan.dart';

class StorageService {
  static List<LabLoan> _webMemoryCache = [];

  Future<File> get _localFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/lab_loans.json');
  }

  Future<List<LabLoan>> readLoans() async {
    if (kIsWeb) {
      return List<LabLoan>.from(_webMemoryCache);
    }
    try {
      final file = await _localFile;
      if (!await file.exists()) {
        return [];
      }
      final contents = await file.readAsString();
      if (contents.trim().isEmpty) return [];
      final List<dynamic> jsonList = jsonDecode(contents);
      return jsonList
          .map((e) => LabLoan.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> writeLoans(List<LabLoan> loans) async {
    if (kIsWeb) {
      _webMemoryCache = List<LabLoan>.from(loans);
      return;
    }
    final file = await _localFile;
    final jsonString = jsonEncode(loans.map((e) => e.toJson()).toList());
    await file.writeAsString(jsonString);
  }
}
