import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:newberapp/model/article_model.dart';

class NewsApiService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://newsapi.org/v2/';
  final String _apiKey = dotenv.env['API_KEY']!;

  Future<List<Article>> getTopHeadlines({required String category}) async {
    // Sadece 'category' parametresini kullanacak şekilde güncellendi.
    final url = '$_baseUrl/top-headlines?category=$category&apiKey=$_apiKey';

    try {
      final response = await _dio.get(url);
      final List<dynamic> articlesJson = response.data['articles'];
      return articlesJson.map((json) => Article.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Haberler yüklenemedi: $e');
    }
  }

  Future<List<Article>> searchNews({required String query}) async {
    // News API'nin arama için kullandığı endpoint "/everything"dir.
    final url =
        '$_baseUrl/everything?q=$query&sortBy=popularity&apiKey=$_apiKey';

    try {
      final response = await _dio.get(url);
      final List<dynamic> articlesJson = response.data['articles'];
      return articlesJson.map((json) => Article.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Haberler aranamadı: $e');
    }
  }
}
