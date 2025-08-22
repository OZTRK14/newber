import 'package:flutter/material.dart';
import 'package:newberapp/model/article_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Bu sınıf, ChangeNotifier sayesinde C#'taki INotifyPropertyChanged gibi çalışır.
// Değişiklik olduğunda dinleyenlerine haber verir.
class FavoritesProvider with ChangeNotifier {
  List<Article> _favorites = [];
  static const _favoritesKey = 'favorites';

  // Bu public bir "getter" propertysidir. Dışarıdan sadece okunabilir.
  List<Article> get favorites => _favorites;

  // Constructor: Sınıf ilk oluşturulduğunda, kayıtlı favorileri telefondan yükler.
  FavoritesProvider() {
    _loadFavorites();
  }

  // Favori listesini telefona metin olarak kaydeder.
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoritesJson = _favorites
        .map((article) => article.toJson())
        .toList();

    // YENİ EKLENEN SATIR: Ne kaydettiğimizi görelim.
    print('Kaydediliyor: $favoritesJson');

    await prefs.setStringList(_favoritesKey, favoritesJson);
  }

  // Kayıtlı favorileri telefondan okur ve listeyi günceller.
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey);
    if (favoritesJson != null) {
      _favorites = favoritesJson.map((json) => Article.fromJson(json)).toList();
      // Yükleme bitince dinleyenlere haber ver.
      notifyListeners();
    }
  }

  // Bir haberin favorilerde olup olmadığını kontrol eder.
  bool isFavorite(Article article) {
    return _favorites.any((fav) => fav.url == article.url);
  }

  // Listeye yeni bir favori ekler.
  void addFavorite(Article article) {
    if (!isFavorite(article)) {
      _favorites.add(article);
      _saveFavorites(); // Değişikliği kaydet.
      notifyListeners(); // Dinleyenlere haber ver.
    }
  }

  // Listeden bir favoriyi çıkarır.
  void removeFavorite(Article article) {
    _favorites.removeWhere((fav) => fav.url == article.url);
    _saveFavorites(); // Değişikliği kaydet.
    notifyListeners(); // Dinleyenlere haber ver.
  }
}
