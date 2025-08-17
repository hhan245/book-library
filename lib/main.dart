import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/book_detail.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Library',
      routes: {
        '/': (context) => HomeScreen(),
        '/details': (context) => BookDetailScreen(),
      },
    );
  }
}
