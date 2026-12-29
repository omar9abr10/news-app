# Final Presentation Outline — News App

1. **Title** — News App, team members, course/project name.
2. **Problem & idea** — news is scattered across sources; one app to browse
   by category and source, in Arabic and English.
3. **Design process** — AI design tool used, screenshots of Splash,
   Onboarding, Home, News list, Details, Drawer (light + dark, AR + EN).
4. **App flow** — Splash → Onboarding → Home → Category → Source →
   News List → Details → Read full article on web (diagram).
5. **Tech stack** — Flutter, Cubit (flutter_bloc), NewsAPI, http,
   SharedPreferences, l10n localization, url_launcher, cached images.
6. **Architecture** — MVVM-style folders: core / data models / features,
   ApiManager (getSources, getNewsBySourceId with pagination + search),
   NewsCubit states, SettingsCubit for theme + language.
7. **Live demo** — first launch (onboarding), pick Sports → switch source →
   search → open article → read full article; then drawer: dark mode +
   switch to Arabic (RTL).
8. **Bonus features** — search with debounce, infinite-scroll pagination,
   pull-to-refresh, persisted theme/language/onboarding, empty & error
   states with retry.
9. **Teamwork & GitHub** — repo link, commit history per member, who built
   which feature.
10. **Challenges & lessons** — NewsAPI Arabic source limits, pagination
    state, RTL layout.
11. **Future work** — favorites/bookmarks, notifications for breaking news,
    offline caching.
12. **Q&A** — thank you.
