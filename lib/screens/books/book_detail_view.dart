import 'package:flutter/material.dart';
import '../../models/book_model.dart';

class BookDetailView extends StatelessWidget {
  final BookModel book;

  BookDetailView({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title ?? 'Book Detail')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (book.cover != null && book.cover!.isNotEmpty)
              Image.network(book.cover!, height: 300, fit: BoxFit.contain),
            SizedBox(height: 20),
            _buildDetailRow('Original Title', book.originalTitle),
            _buildDetailRow('Release Date', book.releaseDate),
            _buildDetailRow('Total Pages', book.pages.toString()),
            _buildDetailRow('Description', book.description),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    if (value == null || value.isEmpty) return SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(child: Text(value, style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
