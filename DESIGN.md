# Design Notes (for the September 2 design submission)

Design direction (recreate/approve in Uizard, Galileo, Figma AI or
Google Stitch, then export screenshots for submission):

- **Style:** clean Material 3, red primary (#C62828), light background
  #F7F8FA / dark background #0F1115, rounded cards (16–20px radius).
- **Splash:** centered newspaper logo in a red gradient circle, app name,
  tagline, loading indicator.
- **Onboarding:** 3 pages (Breaking News / Categories / Language & Style),
  large circular icon, title, description, dots indicator, Skip + Next /
  Get Started.
- **Home:** app bar with drawer button, "Choose a Category" header, 2-column
  grid of gradient category cards (each category has its own gradient +
  icon): General, Business, Entertainment, Health, Science, Sports,
  Technology.
- **News list:** category title, search field, horizontal source chips
  (selected chip highlighted), article cards with cover image, title,
  description, source + date.
- **Details:** cover image, headline, author + date row, description and
  content, full-width "Read Full Article" button.
- **Drawer:** red header with logo, Home, Dark Mode switch, Language
  (English / العربية) radio options. Full RTL support in Arabic.

AI prompt used as a starting point:
"Design a clean bilingual news app: splash screen, 3 onboarding screens,
home with colorful gradient category grid, news list with source chips and
article cards, article details screen, and a drawer with dark mode and
Arabic/English language switch. Material 3, red primary color."

## UI v2 (implemented)

Bold editorial redesign, no extra packages (pure Flutter animations):
- Design system in `lib/core/theme/app_theme.dart`: ink navy + crimson
  (#E11D48) + amber, hero/primary gradients, rounded 18–28px corners,
  heavy typography.
- Splash: full-screen gradient, glass logo card with elastic animation.
- Onboarding: layered gradient circles per page, animated dots,
  gradient CTA button.
- Home: collapsing gradient header (date pill, greeting), staggered
  gradient category cards with glass icon tiles.
- News list: gradient source chips, first article as a big FEATURED
  overlay hero card, compact horizontal cards after it, skeleton
  (shimmer) loading instead of a spinner, nicer empty/error states.
- Details: collapsing image header with title overlay, source badge,
  author/date meta chips, highlighted description, gradient CTA,
  Hero image transition from the list.
- Drawer: gradient header, card-style dark-mode toggle, segmented
  Arabic/English language selector.
- `ui_preview.png` is a design mockup of Home / News List / Details
  (regenerate with `python3 tools/make_ui_preview.py`).

## Final design — EXACTLY 8 screens (2026-12-29)

Board: `news_app_8_screens.png` (regenerate: `python3 tools/make_8_screens.py`).
Clean professional navy/blue design system, consistent across all screens.

1. Splash Screen — logo + app name
2. Onboarding 1 — Discover by Category
3. Onboarding 2 — Browse Trusted Sources
4. Onboarding 3 — Stay Informed + Get Started
5. Home Screen — featured news + all 7 categories; Drawer is a
   component here (Light/Dark switch, English/Arabic switch)
6. News Sources Screen — sources for the selected category
7. News Articles Screen — articles of the selected source, source
   chips to switch sources, image/title/description/source/date
8. News Details Screen — image, headline, source, date, description,
   prominent Read Full Article button

No Search, Bookmarks, Profile, Notifications, Settings or any extra
screens. EN LTR + AR RTL, Light + Dark supported via l10n + theme.
Flutter code follows the same flow: splash → onboarding (3 pages) →
home → sources_screen → articles_screen → news_details.
