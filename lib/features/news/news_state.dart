import '../../data/models/news_response.dart';
import '../../data/models/source_response.dart';

enum NewsStatus { initial, loadingSources, loadingNews, success, failure }

class NewsState {
  final NewsStatus status;
  final List<Source> sources;
  final String? selectedSourceId;
  final List<Article> articles;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final String? errorMessage;

  const NewsState({
    this.status = NewsStatus.initial,
    this.sources = const [],
    this.selectedSourceId,
    this.articles = const [],
    this.page = 1,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  NewsState copyWith({
    NewsStatus? status,
    List<Source>? sources,
    String? selectedSourceId,
    List<Article>? articles,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    String? errorMessage,
  }) {
    return NewsState(
      status: status ?? this.status,
      sources: sources ?? this.sources,
      selectedSourceId: selectedSourceId ?? this.selectedSourceId,
      articles: articles ?? this.articles,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      // Pass '' to clear the previous error.
      errorMessage:
          errorMessage == null || errorMessage.isEmpty ? null : errorMessage,
    );
  }
}
