# DailyFix Pro

> A modern service marketplace mobile application built with Flutter and GetX state management.
 

## 📱 Overview

DailyFix Pro is a comprehensive service marketplace application that connects service seekers with professional service providers. The app features a clean, intuitive UI with smooth animations and optimized performance.

## ✨ Features

- **Service Discovery** – Browse categories and find service providers
- **Provider Profiles** – View detailed provider information, ratings, and reviews
- **Job Posting** – Post service requests with specifications
- **Booking System** – Book services with flexible scheduling
- **User Profiles** – Manage account settings and preferences
- **Search & Filter** – Find services quickly with smart search

## 🏗️ Architecture

```
lib/
├── bindings/          # GetX dependency injection
├── controllers/       # GetX state controllers
├── core/              # Theme, constants
├── models/            # Data models
├── screens/           # UI screens
├── services/          # Data services
└── widgets/           # Reusable components
```

### State Management

The app uses **GetX** for reactive state management:

| Controller | Purpose |
|------------|---------|
| `HomeController` | Categories, providers, loading state |
| `CategoryController` | Category filtering and selection |
| `ProviderController` | Provider details and selection |
| `SearchController` | Search queries and results |
| `AuthController` | Authentication state |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.10+
- Dart 3.0+
- Android Studio / VS Code
- Android SDK (for Android builds)
- Xcode (for iOS builds, macOS only)

### Installation

```bash
# Clone the repository
git clone https://github.com/your-username/hire_bd.git
cd hire_bd

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Running on Different Platforms

```bash
# Android
flutter run -d android

# iOS (macOS only)
flutter run -d ios

# Web
flutter run -d chrome

# Windows
flutter run -d windows
```

## 📂 Data Structure

The app uses local JSON files for data:

| File | Description |
|------|-------------|
| `assets/json/categories.json` | Service categories |
| `assets/json/providers.json` | Provider listings |
| `assets/json/services.json` | Service definitions |

## 🎨 UI Components

- **RobustImage** – Optimized image loading with caching
- **ProviderCard** – Reusable provider display card
- **ProfileHeader** – User profile header widget
- **SocialLoginButton** – Social authentication buttons

## 🔧 Configuration

### Theme Customization

Edit `lib/core/theme.dart` to customize:

- Primary/accent colors
- Typography
- Button styles
- Input decorations

## 📝 Demo Credentials

| Field | Value |
|-------|-------|
| Email | `demo@test.com` |
| Password | `password` |

## 🛠️ Development

### Code Quality

```bash
# Analyze code
flutter analyze

# Format code
dart format lib/

# Run tests
flutter test
```

### Build Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `get` | ^4.7.3 | State management & navigation |
| `shared_preferences` | ^2.3.3 | Local storage |
| `path_provider` | ^2.1.0 | File system access |

## 🗺️ Roadmap

- [ ] Backend API integration
- [ ] Push notifications
- [ ] Payment gateway
- [ ] Real-time chat
- [ ] Location-based services
- [ ] Multi-language support

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please read our contributing guidelines before submitting PRs.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

<p align="center">
  Made with ❤️ using Flutter
</p>
