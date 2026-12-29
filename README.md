# News App — تطبيق الأخبار

Flutter News App built to the project requirements: Splash → Onboarding →
Home (categories) → Sources → News List → News Details → Read full article
on the web.

## Features

- Splash screen, then onboarding (shown once, saved with SharedPreferences)
- 7 news categories: General, Business, Entertainment, Health, Science,
  Sports, Technology
- News sources per category, switchable via chips
- Articles per source with images, pagination (infinite scroll)
  and pull-to-refresh
- News details screen with "Read Full Article" opening the original link
- Exactly 8 screens: Splash, Onboarding x3, Home (featured +
  categories, Drawer component), Sources, Articles, Details
- Drawer: Light/Dark mode + Arabic/English language switch
- Full localization with Flutter `l10n` (`.arb` files in `lib/l10n`)
- Cubit (`flutter_bloc`) state management, clean MVVM-style structure
- Theme and language choices are persisted

## Project structure

```
lib/
  main.dart / app.dart
  core/        constants (API key, endpoints), network (ApiManager),
               theme, utils (CacheHelper, category names)
  data/models/ SourceResponse, NewsResponse, CategoryModel
  features/    splash, onboarding, home (+drawer), news (Cubit, list,
               pagination), news_details, settings (Cubit)
  l10n/        app_en.arb, app_ar.arb  (generated code in l10n/generated)
```

## Getting started

1. Create a free account at <https://newsapi.org/register> and copy your
   API key.
2. Add the key — either replace `YOUR_NEWS_API_KEY` in
   `lib/core/constants/api_constants.dart`, or run with:
   `flutter run --dart-define=NEWS_API_KEY=your_key_here`
3. If the `android/` and `ios/` folders are missing (source-only copy),
   generate them once with: `flutter create .`
4. Then:
   ```
   flutter pub get
   flutter run
   ```

> Note: NewsAPI's free plan is for development use. Arabic sources are
> limited on NewsAPI, so some categories may show fewer/no Arabic sources —
> the app handles that with a clear empty-state message.

## Team / GitHub

Team leader creates the repository and adds the team; every member commits
from their own GitHub account so participation is visible in the history.
Suggested split: Splash+Onboarding / Home+Drawer / Sources+News Cubit /
Details+Localization — one feature folder per member.
