import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/book.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:1337/api';

  static Future<List<Book>> fetchBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books?populate=*'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body)['data'];
      return data.map<Book>((book) => Book.fromJson(book)).toList();
    } else {
      throw Exception('Failed to load books');
    }
  }

  static Future<void> addBook(Map<String, dynamic> bookData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/books'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'data': bookData}),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add book');
    }
  }
}
