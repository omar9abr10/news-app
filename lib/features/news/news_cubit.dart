import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/api_manager.dart';
import '../../data/models/source_response.dart';
import 'news_state.dart';

/// Screen 6 (News Sources): [loadSources] only.
/// Screen 7 (News Articles): created with the sources + chosen source,
/// then [loadArticles]; [selectSource] switches source, [loadMore]
/// paginates. No search screen/feature in the UI.
class NewsCubit extends Cubit<NewsState> {
  NewsCubit({
    List<Source> sources = const [],
    String? selectedSourceId,
  }) : super(NewsState(
          sources: sources,
          selectedSourceId: selectedSourceId,
        ));

  static const int _pageSize = 20;

  Future<void> loadSources(String categoryId, String language) async {
    emit(state.copyWith(status: NewsStatus.loadingSources, errorMessage: ''));
    try {
      final response = await ApiManager.getSources(categoryId, language);
      final sources = (response?.sources ?? [])
          .where((s) => (s.id ?? '').isNotEmpty)
          .toList();
      if (sources.isEmpty) {
        emit(state.copyWith(
          status: NewsStatus.failure,
          sources: const [],
          articles: const [],
          errorMessage: 'no_sources',
        ));
        return;
      }
      emit(state.copyWith(
        status: NewsStatus.success,
        sources: sources,
        selectedSourceId: sources.first.id,
        errorMessage: '',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: NewsStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> loadArticles(String language) =>
      _fetchNews(language: language, page: 1, append: false);

  Future<void> selectSource(String sourceId, String language) async {
    if (sourceId == state.selectedSourceId &&
        state.status == NewsStatus.success &&
        state.articles.isNotEmpty) {
      return;
    }
    emit(state.copyWith(selectedSourceId: sourceId, articles: const []));
    await _fetchNews(language: language, page: 1, append: false);
  }

  Future<void> refresh(String language) =>
      _fetchNews(language: language, page: 1, append: false);

  Future<void> loadMore(String language) async {
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.status == NewsStatus.loadingNews) {
      return;
    }
    emit(state.copyWith(isLoadingMore: true));
    await _fetchNews(language: language, page: state.page + 1, append: true);
  }

  Future<void> _fetchNews({
    required String language,
    required int page,
    required bool append,
  }) async {
    final sourceId = state.selectedSourceId;
    if (sourceId == null) return;
    if (!append) {
      emit(state.copyWith(status: NewsStatus.loadingNews, errorMessage: ''));
    }
    try {
      final response = await ApiManager.getNewsBySourceId(
        sourceId: sourceId,
        language: language,
        page: page,
        pageSize: _pageSize,
      );
      final fetched = response?.articles ?? [];
      final articles = append ? [...state.articles, ...fetched] : fetched;
      emit(state.copyWith(
        status: NewsStatus.success,
        articles: articles,
        page: page,
        hasMore: fetched.isNotEmpty &&
            articles.length < (response?.totalResults ?? 0),
        isLoadingMore: false,
        errorMessage: '',
      ));
    } catch (e) {
      emit(state.copyWith(
        status: append ? NewsStatus.success : NewsStatus.failure,
        isLoadingMore: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
