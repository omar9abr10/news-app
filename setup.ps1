# News App - one-time setup (Windows / PowerShell)
# Run from inside the news_app_new folder:  .\setup.ps1
$ErrorActionPreference = "Stop"

Write-Host "1) Generating android/ios/web platform folders..." -ForegroundColor Cyan
flutter create . --project-name news_app --org com.example

Write-Host "2) Installing packages..." -ForegroundColor Cyan
flutter pub get

Write-Host ""
Write-Host "Done. Next steps:" -ForegroundColor Green
Write-Host "  - Put your NewsAPI key in lib\core\constants\api_constants.dart"
Write-Host "    (or edit .vscode\launch.json and replace YOUR_NEWS_API_KEY)"
Write-Host "  - Start an emulator or connect your phone"
Write-Host "  - Press F5 in VS Code, or run: flutter run"
