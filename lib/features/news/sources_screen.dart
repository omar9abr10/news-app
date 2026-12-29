import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/category_name.dart';
import '../../core/widgets/fade_slide_in.dart';
import '../../data/models/source_response.dart';
import '../../l10n/generated/app_localizations.dart';
import 'articles_screen.dart';
import 'news_cubit.dart';
import 'news_state.dart';

/// Screen 6 — News Sources for the selected category.
class SourcesScreen extends StatelessWidget {
  final String categoryId;

  const SourcesScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    return BlocProvider(
      create: (_) => NewsCubit()..loadSources(categoryId, language),
      child: _SourcesView(categoryId: categoryId, language: language),
    );
  }
}

class _SourcesView extends StatelessWidget {
  final String categoryId;
  final String language;

  const _SourcesView({required this.categoryId, required this.language});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(categoryName(context, categoryId))),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state.status == NewsStatus.loadingSources ||
              state.status == NewsStatus.initial) {
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                for (var i = 0; i < 6; i++) ...[
                  const ShimmerBox(height: 92, radius: 22),
                  const SizedBox(height: 14),
                ],
              ],
            );
          }
          if (state.status == NewsStatus.failure) {
            return _Message(
              message: state.errorMessage == 'no_sources'
                  ? l10n.noSources
                  : l10n.somethingWrong,
              retryLabel: l10n.retry,
              onRetry: () =>
                  context.read<NewsCubit>().loadSources(categoryId, language),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: Text(
                  l10n.selectSource,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  itemCount: state.sources.length,
                  itemBuilder: (context, i) {
                    final source = state.sources[i];
                    return FadeSlideIn(
                      index: i % 8,
                      child: _SourceCard(
                        source: source,
                        selected: source.id == state.selectedSourceId,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ArticlesScreen(
                              categoryId: categoryId,
                              sources: state.sources,
                              sourceId: source.id!,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  final Source source;
  final bool selected;
  final VoidCallback onTap;

  const _SourceCard({
    required this.source,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final name = source.name ?? '';
    final initial = name.isEmpty ? '?' : name.characters.first.toUpperCase();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: selected
                    ? AppColors.primary
                    : Colors.black.withValues(alpha: 0.06),
                width: selected ? 1.8 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if ((source.description ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          source.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18,
                  color: selected ? AppColors.primary : Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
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
