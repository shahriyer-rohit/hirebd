# DailyFix Pro

DailyFix Pro is a simple Flutter service marketplace app. Users can browse service categories, search providers, view provider details, post jobs, book services, and manage a basic profile.

The project is intentionally beginner-friendly. It uses plain Flutter widgets, `Navigator`, local sample data, and `setState()`.

## Features

- Login, signup, and guest demo mode
- Home screen with categories and provider search
- Service detail screen before posting a job
- Provider list and provider profile screens
- Favorite provider button
- Booking form with date and time selection
- Post job form
- My Jobs screen with pending and accepted tabs
- Job detail screen with complete/contact actions
- User profile edit screen

## Tech Stack

- Flutter SDK
- Dart
- Material Design
- Navigator routes
- StatefulWidget and StatelessWidget
- setState()
- Local sample data

## Project Structure

```text
lib/
  main.dart
  core/
    theme.dart
  models/
    category_model.dart
    job_model.dart
    provider_model.dart
    user_model.dart
  screens/
    auth/
    booking/
    category/
    home/
    job/
    jobs/
    profile/
    provider/
  utils/
    sample_data.dart
  widgets/
    asset_image.dart
    common_widgets.dart
    job_card.dart
    profile_header.dart
    provider_card.dart
    skeleton_loader.dart
    social_login_button.dart
```

## Demo Login

```text
Email: demo@dailyfix.com
Password: 123456
```

You can also use the Skip button on the login screen.

## Getting Started

Install dependencies:

```bash
flutter pub get
```

Run the app:

```bash
flutter run
```

Run on Chrome:

```bash
flutter run -d chrome
```

Analyze the code:

```bash
flutter analyze
```

Format the code:

```bash
dart format lib
```

Build for web:

```bash
flutter build web
```

Build Android APK:

```bash
flutter build apk --release
```

## Data

The app currently uses local sample data from:

```text
lib/utils/sample_data.dart
```

No API, database, Firebase, repository layer, or state management package is used.

## Upload To GitHub

Run these commands from the project folder.

If this is a new repository:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY_NAME.git
git push -u origin main
```

If the repository already exists locally:

```bash
git status
git add .
git commit -m "Update Flutter project"
git push
```

If the remote is not connected yet:

```bash
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY_NAME.git
git push -u origin main
```

Before pushing, check what will be uploaded:

```bash
git status
git diff --stat
```
