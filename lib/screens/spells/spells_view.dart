import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'spells_controller.dart';

class SpellsView extends GetView<SpellsController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.spells.length,
        itemBuilder: (context, index) {
          final spell = controller.spells[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                spell.spell ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                spell.use ?? '',
                style: const TextStyle(color: Colors.grey),
              ),
              trailing: Obx(
                () => IconButton(
                  icon: Icon(
                    controller.isFavorite(spell.index!)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: controller.isFavorite(spell.index!)
                        ? Colors.red
                        : null,
                  ),
                  onPressed: () {
                    controller.toggleFavorite(spell);
                  },
                ),
              ),
            ),
          );
        },
      );
    });
  }
}
