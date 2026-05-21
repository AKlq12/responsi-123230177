import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../models/spell_model.dart';
import '../../services/api_service.dart';
import '../../services/hive_service.dart';

class SpellsController extends GetxController {
  var spells = <SpellModel>[].obs;
  var isLoading = true.obs;
  final hiveService = Get.find<HiveService>();

  var favoriteIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    _loadFavorites();
  }

  void _loadFavorites() {
    final favs = hiveService.getFavorites();
    favoriteIds.assignAll(favs.map((e) => e.index!));
  }

  void fetchSpells() async {
    try {
      isLoading(true);
      var fetchedSpells = await ApiService().getSpells();
      spells.assignAll(fetchedSpells);
    } finally {
      isLoading(false);
    }
  }

  bool isFavorite(int index) {
    return favoriteIds.contains(index);
  }

  void toggleFavorite(SpellModel spell) {
    hiveService.toggleFavorite(spell);
    if (favoriteIds.contains(spell.index)) {
      favoriteIds.remove(spell.index);
      Get.snackbar(
        'Remove!',
        '${spell.spell} removed from fav list',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } else {
      favoriteIds.add(spell.index!);
      Get.snackbar(
        'Add!',
        '${spell.spell} successfully added to fav list',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}
