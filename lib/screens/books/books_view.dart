import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'books_controller.dart';
import 'book_detail_view.dart';

class BooksView extends GetView<BooksController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      return ListView.builder(
        itemCount: controller.books.length,
        itemBuilder: (context, index) {
          final book = controller.books[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: book.cover != null && book.cover!.isNotEmpty
                  ? Image.network(
                      book.cover!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.person),
                    )
                  : Icon(Icons.person),
              title: Text(book.title ?? 'Unknown'),
              subtitle: Text('Release Date: ${book.releaseDate}'),
              onTap: () {
                Get.to(() => BookDetailView(book: book));
              },
            ),
          );
        },
      );
    });
  }
}
