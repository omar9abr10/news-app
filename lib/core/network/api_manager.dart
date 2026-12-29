import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../../data/models/news_response.dart';
import '../../data/models/source_response.dart';

/// Handles all NewsAPI requests.
class ApiManager {
  ApiManager._();

  static Future<SourceResponse?> getSources(
    String categoryID,
    String language,
  ) async {
    final Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryID,
      'language': language,
    });

    try {
      final response = await http.get(url);
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode != 200) {
        throw Exception(json['message'] ?? 'Failed to load sources');
      }
      return SourceResponse.fromJson(json);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<NewsResponse?> getNewsBySourceId({
    required String sourceId,
    required String language,
    int page = 1,
    int pageSize = 20,
    String? query,
  }) async {
    final Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
      'language': language,
      'page': page.toString(),
      'pageSize': pageSize.toString(),
      'sortBy': 'publishedAt',
      if (query != null && query.isNotEmpty) 'q': query,
    });

    try {
      final response = await http.get(url);
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode != 200) {
        throw Exception(json['message'] ?? 'Failed to load news');
      }
      return NewsResponse.fromJson(json);
    } catch (e) {
      throw Exception(e);
    }
  }
}
