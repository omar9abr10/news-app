class SourceResponse {
  final String? status;
  final List<Source> sources;

  SourceResponse({this.status, required this.sources});

  factory SourceResponse.fromJson(Map<String, dynamic> json) {
    final list = json['sources'] as List<dynamic>? ?? [];
    return SourceResponse(
      status: json['status'] as String?,
      sources: list
          .map((e) => Source.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Source {
  final String? id;
  final String? name;
  final String? description;
  final String? url;
  final String? category;
  final String? language;
  final String? country;

  Source({
    this.id,
    this.name,
    this.description,
    this.url,
    this.category,
    this.language,
    this.country,
  });

  factory Source.fromJson(Map<String, dynamic> json) => Source(
        id: json['id'] as String?,
        name: json['name'] as String?,
        description: json['description'] as String?,
        url: json['url'] as String?,
        category: json['category'] as String?,
        language: json['language'] as String?,
        country: json['country'] as String?,
      );
}
