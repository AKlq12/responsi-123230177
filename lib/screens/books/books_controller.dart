import 'package:get/get.dart';
import '../../models/book_model.dart';
import '../../services/api_service.dart';

class BooksController extends GetxController {
  var books = <BookModel>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  void fetchBooks() async {
    try {
      isLoading(true);
      var fetchedBooks = await ApiService().getBooks();
      books.assignAll(fetchedBooks);
    } finally {
      isLoading(false);
    }
  }
}
