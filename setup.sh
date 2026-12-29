#!/usr/bin/env bash
# News App - one-time setup (macOS / Linux)
# Run from inside the news_app_new folder:  bash setup.sh
set -e

echo "1) Generating android/ios/web platform folders..."
flutter create . --project-name news_app --org com.example

echo "2) Installing packages..."
flutter pub get

echo
echo "Done. Next steps:"
echo "  - Put your NewsAPI key in lib/core/constants/api_constants.dart"
echo "    (or edit .vscode/launch.json and replace YOUR_NEWS_API_KEY)"
echo "  - Start an emulator or connect your phone"
echo "  - Press F5 in VS Code, or run: flutter run"
