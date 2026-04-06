import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String _key = 'ciudades_favoritas';

  // Obtiene la lista de ciudades guardadas
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  // Agrega una ciudad a favoritos si no existe ya
  Future<void> addFavorite(String city) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    if (!favorites.contains(city)) {
      favorites.add(city);
      await prefs.setStringList(_key, favorites);
    }
  }

  // Elimina una ciudad de la lista de favoritos
  Future<void> removeFavorite(String city) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    favorites.remove(city);
    await prefs.setStringList(_key, favorites);
  }
}
