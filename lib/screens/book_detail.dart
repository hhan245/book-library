import 'package:flutter/material.dart';
import '../models/book.dart';

class BookDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Book book = ModalRoute.of(context)!.settings.arguments as Book;

    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(book.bookCover, height: 200),
            SizedBox(height: 16),
            Text(book.title, style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('Author: ${book.author}'),
            Text('Genre: ${book.genre}'),
            Text('Status: ${book.status}'),
            Text('Rating: ${book.rating}/5'),
            SizedBox(height: 16),
            Text('User Feeling:'),
            Text(book.userFeeling),
          ],
        ),
      ),
    );
  }
}
