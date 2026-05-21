import 'package:get/get.dart';
import 'home_controller.dart';
import '../books/books_controller.dart';
import '../spells/spells_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<BooksController>(() => BooksController());
    Get.lazyPut<SpellsController>(() => SpellsController());
  }
}
