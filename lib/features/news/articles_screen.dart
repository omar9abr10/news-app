import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/category_name.dart';
import '../../core/widgets/fade_slide_in.dart';
import '../../data/models/source_response.dart';
import '../../l10n/generated/app_localizations.dart';
import 'article_card.dart';
import 'news_cubit.dart';
import 'news_state.dart';

/// Screen 7 — News Articles from the selected source.
/// Source chips at the top let the user switch sources.
class ArticlesScreen extends StatelessWidget {
  final String categoryId;
  final List<Source> sources;
  final String sourceId;

  const ArticlesScreen({
    super.key,
    required this.categoryId,
    required this.sources,
    required this.sourceId,
  });

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    return BlocProvider(
      create: (_) => NewsCubit(sources: sources, selectedSourceId: sourceId)
        ..loadArticles(language),
      child: _ArticlesView(categoryId: categoryId, language: language),
    );
  }
}

class _ArticlesView extends StatefulWidget {
  final String categoryId;
  final String language;

  const _ArticlesView({required this.categoryId, required this.language});

  @override
  State<_ArticlesView> createState() => _ArticlesViewState();
}

class _ArticlesViewState extends State<_ArticlesView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      context.read<NewsCubit>().loadMore(widget.language);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(categoryName(context, widget.categoryId))),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.sources.isNotEmpty)
                SizedBox(
                  height: 58,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 9,
                    ),
                    itemCount: state.sources.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 9),
                    itemBuilder: (context, i) {
                      final source = state.sources[i];
                      return _SourceChip(
                        label: source.name ?? '',
                        selected: source.id == state.selectedSourceId,
                        onTap: () => context
                            .read<NewsCubit>()
                            .selectSource(source.id!, widget.language),
                      );
                    },
                  ),
                ),
              Expanded(child: _buildArticles(context, state, l10n)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildArticles(
    BuildContext context,
    NewsState state,
    AppLocalizations l10n,
  ) {
    if (state.status == NewsStatus.loadingNews && state.articles.isEmpty) {
      return const _SkeletonList();
    }
    if (state.status == NewsStatus.failure && state.articles.isEmpty) {
      return _Message(
        message: l10n.somethingWrong,
        retryLabel: l10n.retry,
        onRetry: () => context.read<NewsCubit>().loadArticles(widget.language),
      );
    }
    if (state.articles.isEmpty) {
      return Center(child: Text(l10n.noArticles));
    }

    final rest = state.articles.skip(1).toList();
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => context.read<NewsCubit>().refresh(widget.language),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: 2 + rest.length + (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, i) {
          if (i == 0) {
            return FadeSlideIn(
              child: FeaturedArticleCard(article: state.articles.first),
            );
          }
          if (i == 1) {
            if (rest.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Row(
                children: [
                  Container(
                    width: 5,
                    height: 24,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    l10n.latestNews,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            );
          }
          final articleIndex = i - 2;
          if (articleIndex == rest.length) {
            return const Padding(
              padding: EdgeInsets.all(22),
              child: Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            );
          }
          return FadeSlideIn(
            index: articleIndex % 6,
            child: ArticleCard(article: rest[articleIndex]),
          );
        },
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SourceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          gradient: selected ? AppColors.primaryGradient : null,
          color: selected ? null : (isDark ? AppColors.darkCard : Colors.white),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? Colors.transparent
                : Colors.black.withValues(alpha: isDark ? 0.0 : 0.07),
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.38),
                    blurRadius: 16,
                    offset: const Offset(0, 7),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: selected
                  ? Colors.white
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _SkeletonList extends StatelessWidget {
  const _SkeletonList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      children: [
        const ShimmerBox(height: 300, radius: 28),
        const SizedBox(height: 22),
        const ShimmerBox(height: 24, width: 160),
        const SizedBox(height: 16),
        for (var i = 0; i < 4; i++) ...[
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerBox(height: 108, width: 108, radius: 18),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(height: 16),
                    SizedBox(height: 10),
                    ShimmerBox(height: 16),
                    SizedBox(height: 10),
                    ShimmerBox(height: 14, width: 120),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  const _Message({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.10),
              ),
              child: const Icon(
                Icons.cloud_off_rounded,
                size: 50,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 22),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 200,
              child: FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(retryLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
