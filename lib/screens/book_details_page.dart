import 'package:flutter/material.dart';
import '../widgets/shared.dart';
import '../models/book_model.dart';

class BookDetailsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final BookModel book = ModalRoute.of(context)!.settings.arguments as BookModel;

    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(children: [
            ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network(book.coverUrl, height: 260, fit: BoxFit.cover)),
            SizedBox(height: 12),
            Text(book.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(book.authors?.join(', ') ?? '', style: TextStyle(color: Colors.grey[700])),
            SizedBox(height: 12),
            Expanded(child: SingleChildScrollView(child: Text(book.description ?? book.shortDescription ?? 'Sem sinopse disponível', style: TextStyle(height: 1.4)))),
            SizedBox(height: 10),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {}, child: Text('Open Book'))),
          ]),
        ),
      ),
    );
  }
}