import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/article.dart';

class NewsService {
  Future<List<Article>> fetchNews(String category) async {
    final categoryPart = category.isEmpty ? '' : '&category=$category';
    final url = Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us$categoryPart&apiKey=$apiKey');

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final list = data['articles'] as List<dynamic>;
      return list
          .map((e) => Article.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Error ${response.statusCode}');
    }
  }
}