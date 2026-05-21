import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../models/spell_model.dart';
import '../../services/hive_service.dart';
import '../spells/spells_controller.dart';
import '../../services/notification_service.dart';

class FavoritesController extends GetxController {
  var favorites = <SpellModel>[].obs;
  final hiveService = Get.find<HiveService>();

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    favorites.assignAll(hiveService.getFavorites());
  }

  void removeFavorite(SpellModel spell) {
    hiveService.toggleFavorite(spell);
    loadFavorites();

    if (Get.isRegistered<SpellsController>()) {
      Get.find<SpellsController>().favoriteIds.remove(spell.index);
    }

    NotificationService.showNotification(
      id: spell.index!,
      title: 'Spell Removed',
      body: '${spell.spell} has been removed from your favorites.',
    );

    Get.snackbar(
      'Remove!',
      '${spell.spell} removed from fav list',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }
}
