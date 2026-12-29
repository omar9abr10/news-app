class NewsResponse {
  final String? status;
  final int totalResults;
  final List<Article> articles;

  NewsResponse({
    this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    final list = json['articles'] as List<dynamic>? ?? [];
    return NewsResponse(
      status: json['status'] as String?,
      totalResults: (json['totalResults'] as num?)?.toInt() ?? 0,
      articles: list
          .map((e) => Article.fromJson(e as Map<String, dynamic>))
          .where((a) => (a.title ?? '').isNotEmpty && a.title != '[Removed]')
          .toList(),
    );
  }
}

class Article {
  final ArticleSource? source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        source: json['source'] == null
            ? null
            : ArticleSource.fromJson(json['source'] as Map<String, dynamic>),
        author: json['author'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        url: json['url'] as String?,
        urlToImage: json['urlToImage'] as String?,
        publishedAt: json['publishedAt'] as String?,
        content: json['content'] as String?,
      );

  /// NewsAPI truncates content with a trailing "[+1234 chars]" marker.
  String get cleanContent =>
      (content ?? '').replaceAll(RegExp(r'\s*\[\+\d+ chars\]\s*$'), '');
}

class ArticleSource {
  final String? id;
  final String? name;

  ArticleSource({this.id, this.name});

  factory ArticleSource.fromJson(Map<String, dynamic> json) => ArticleSource(
        id: json['id'] as String?,
        name: json['name'] as String?,
      );
}
