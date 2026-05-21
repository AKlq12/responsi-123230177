import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../books/books_view.dart';
import '../spells/spells_view.dart';
import '../profile/profile_view.dart';
import '../../routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  List<Widget> get pages => [BooksView(), SpellsView(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(
            controller.currentIndex.value == 0
                ? 'Harry Potter Characters'
                : controller.currentIndex.value == 1
                ? 'Harry Potter Spells Gallery'
                : 'Profil',
            style: TextStyle(fontSize: 18),
          ),
          actions: [
            if (controller.currentIndex.value == 1)
              IconButton(
                icon: Icon(Icons.favorite_border),
                onPressed: () {
                  Get.toNamed(Routes.FAVORITES);
                },
              ),
          ],
        ),
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.people),
              label: 'Characters',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_fix_high),
              label: 'Spells',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
