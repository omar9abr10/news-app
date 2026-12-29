import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/data/models/news_response.dart';
import 'package:news_app/data/models/source_response.dart';

void main() {
  test('parses sources response', () {
    final response = SourceResponse.fromJson({
      'status': 'ok',
      'sources': [
        {'id': 'bbc-news', 'name': 'BBC News', 'category': 'general'},
      ],
    });
    expect(response.sources.single.id, 'bbc-news');
  });

  test('parses news response and cleans content', () {
    final response = NewsResponse.fromJson({
      'status': 'ok',
      'totalResults': 1,
      'articles': [
        {
          'source': {'id': 'bbc-news', 'name': 'BBC News'},
          'title': 'Headline',
          'content': 'Body text [+123 chars]',
        },
      ],
    });
    expect(response.articles.single.cleanContent, 'Body text');
  });
}
