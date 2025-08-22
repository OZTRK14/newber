import 'package:flutter/material.dart';
import 'package:newberapp/model/article_model.dart';
import 'package:newberapp/services/news_api_service.dart';

class NewsProvider with ChangeNotifier {
  final NewsApiService _apiService = NewsApiService();

  // --- KATEGORİYE GÖRE HABERLER İÇİN OLAN BÖLÜM ---
  final Map<String, List<Article>> _articlesByCategory = {};
  Map<String, List<Article>> get articlesByCategory => _articlesByCategory;

  final Map<String, bool> _loadingStatus = {};
  bool isLoading(String category) => _loadingStatus[category] ?? false;

  Future<void> fetchNews(String category) async {
    if (_articlesByCategory.containsKey(category)) {
      return;
    }

    _loadingStatus[category] = true;
    notifyListeners();

    try {
      final articles = await _apiService.getTopHeadlines(category: category);
      _articlesByCategory[category] = articles;
    } catch (e) {
      print(e);
    } finally {
      _loadingStatus[category] = false;
      notifyListeners();
    }
  }

  // --- ARAMA ÖZELLİĞİ İÇİN YENİ EKLENEN BÖLÜM ---
  List<Article> _searchResults = [];
  List<Article> get searchResults => _searchResults;

  bool _isSearching = false;
  bool get isSearching => _isSearching;

  Future<void> search(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _searchResults = [];
    notifyListeners();

    try {
      final results = await _apiService.searchNews(query: query);
      _searchResults = results;
    } catch (e) {
      print(e);
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }
}
