import 'package:hive_flutter/hive_flutter.dart';
import '../models/meal.dart';

class FavoriteService {
  static const String _boxName = 'favorites';

  static Box<Meal> get _box => Hive.box<Meal>(_boxName);

  static Future<void> addFavorite(Meal meal) async {
    await _box.put(meal.idMeal, meal);
  }

  static Future<void> removeFavorite(String idMeal) async {
    await _box.delete(idMeal);
  }

  static bool isFavorite(String idMeal) {
    return _box.containsKey(idMeal);
  }

  static List<Meal> getAllFavorites() {
    return _box.values.toList();
  }

  static Stream<BoxEvent> watchFavorites() {
    return _box.watch();
  }
}
