import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/lab_loan.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/albums';

  Future<List<LabLoan>> fetchInitialLoans() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => LabLoan.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load initial lab loans');
    }
  }

  Future<LabLoan> createLoan(LabLoan loan) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(loan.toJson()),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return loan;
    } else {
      throw Exception('Failed to submit loan');
    }
  }

  Future<void> deleteLoan(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete loan');
    }
  }
}
