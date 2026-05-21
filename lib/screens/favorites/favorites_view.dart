import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'favorites_controller.dart';

class FavoritesView extends GetView<FavoritesController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorite Spell')),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return Center(child: Text('No favorites yet'));
        }
        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final spell = controller.favorites[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: Icon(Icons.book),
                title: Text(spell.spell ?? ''),
                subtitle: Text(spell.use ?? ''),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    controller.removeFavorite(spell);
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
