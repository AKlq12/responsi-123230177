import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/spell_model.dart';

class HiveService extends GetxService {
  late Box<SpellModel> _favoritesBox;
  final RxInt favoriteCount = 0.obs;

  Future<HiveService> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(SpellModelAdapter());
    }
    _favoritesBox = await Hive.openBox<SpellModel>('favoritesBox');
    favoriteCount.value = _favoritesBox.length;
    return this;
  }

  bool isFavorite(int index) {
    return _favoritesBox.containsKey(index);
  }

  void toggleFavorite(SpellModel spell) {
    if (isFavorite(spell.index!)) {
      _favoritesBox.delete(spell.index!);
    } else {
      _favoritesBox.put(spell.index!, spell);
    }
    favoriteCount.value = _favoritesBox.length;
  }

  List<SpellModel> getFavorites() {
    return _favoritesBox.values.toList();
  }
}
