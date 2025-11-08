# 🎬 Movie App Flutter

A modern, feature-rich Flutter application that displays popular movies using The Movie Database (TMDB) API. Built with clean architecture, state management, and theming support.

## ✨ Features

- 📱 **Popular Movies List**: Browse popular movies with pagination
- 🎥 **Movie Details**: View detailed information about each movie
- 🖼️ **Image Caching**: Efficient image loading and caching using `cached_network_image`
- 🌓 **Dark/Light Theme**: Toggle between dark and light themes with smooth transitions
- 💾 **Local Caching**: Cache movie data using Hive for offline access
- 🏗️ **Clean Architecture**: Separation of concerns with data, domain, and presentation layers
- 🔄 **State Management**: Using BLoC pattern with `flutter_bloc`
- ⚡ **Optimized Performance**: Lazy loading and efficient state management
- 🎨 **Material Design**: Modern UI following Material Design guidelines



## 🏗️ Architecture

This project follows **Clean Architecture** principles:

```
lib/
├── core/
│   ├── constants/       # API constants and app-wide constants
│   ├── error/          # Error handling
│   ├── usecase/        # Base use case
│   └── usescases/      # Specific use cases
│
├── features/
│   └── movies/
│       ├── data/
│       │   ├── datasources/  # Local and remote data sources
│       │   ├── models/       # Data models
│       │   ├── domain/       # Domain entities
│       │   └── repositories/ # Repository implementations
│       │
│       └── presentation/
│           ├── cubit/        # State management (BLoC/Cubit)
│           ├── screens/      # UI screens
│           └── widget/       # Reusable widgets
│
└── them/
    └── cubit/          # Theme management
```

## 🛠️ Technologies & Packages

### Core Dependencies
- **flutter_bloc** (^8.1.3) - State management
- **equatable** (^2.0.5) - Value equality
- **hive** (^2.2.3) - Local database
- **hive_flutter** (^1.1.0) - Hive Flutter integration
- **http** (^1.1.0) - HTTP client
- **sentry_flutter** (^7.14.0) - Error tracking
- **cached_network_image** (^3.3.0) - Image caching
- **dartz** (^0.10.1) - Functional programming

### Dev Dependencies
- **flutter_test** - Testing framework
- **flutter_lints** (^3.0.0) - Linting rules
- **hive_generator** (^2.0.1) - Code generation for Hive
- **build_runner** (^2.4.6) - Code generation
- **bloc_test** (^9.1.5) - BLoC testing utilities
- **mocktail** (^1.0.1) - Mocking library

## 🚀 Getting Started

### Prerequisites

- Flutter SDK: >=3.0.0 <4.0.0
- Dart SDK: >=3.0.0
- Android Studio / VS Code
- TMDB API Key

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repository-url>
   cd movie_app_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Get your TMDB API Key**
   - Go to [TMDB](https://www.themoviedb.org/)
   - Create an account
   - Get your API key from [API Settings](https://www.themoviedb.org/settings/api)

4. **Add your API Key**
   - Open `lib/core/constants/api_constant.dart`
   - Replace the `apiKey` with your TMDB API key:
   ```dart
   static const String apiKey = 'YOUR_API_KEY_HERE';
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### Android Configuration

The project includes the following Android configurations:

- **Minimum SDK**: 21
- **Target SDK**: Latest
- **Compile SDK**: Latest
- **Java Version**: 1.8
- **Kotlin Version**: 2.1.0
- **Gradle**: 8.12

#### Internet Permission
Internet permission is already configured in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### Build Configuration

The Gradle configuration has been optimized for:
- Consistent JVM target compatibility
- Kotlin language version 1.9
- Proper incremental compilation

## 🎨 Theming

The app supports both light and dark themes with smooth transitions:

- **Light Theme**: Clean, bright interface
- **Dark Theme**: Easy on the eyes for low-light environments
- **Theme Toggle**: Switch themes instantly from the app

Theme is managed using BLoC pattern and persists across app restarts.

## 📦 State Management

This project uses **BLoC (Business Logic Component)** pattern via `flutter_bloc`:

- **MoviesCubit**: Manages movie list state and pagination
- **ThemeCubit**: Manages app theme state

## 🗄️ Data Storage

- **Remote Data**: TMDB API
- **Local Cache**: Hive database for offline access
- **Image Cache**: `cached_network_image` for image optimization

## 🧪 Testing

Run tests with:
```bash
flutter test
```

The project includes:
- Unit tests
- Widget tests
- BLoC tests using `bloc_test`

## 🐛 Error Tracking

The app uses **Sentry** for error tracking and crash reporting in production.

## 📝 API Reference

This app uses [The Movie Database (TMDB) API](https://www.themoviedb.org/documentation/api):

- **Base URL**: `https://api.themoviedb.org/3`
- **Image Base URL**: `https://image.tmdb.org/t/p/w500`
- **Endpoints Used**:
  - `/movie/popular` - Get popular movies
  - `/movie/{movie_id}` - Get movie details

## 🔨 Build & Release

### Build APK
```bash
flutter build apk --release
```

### Build App Bundle (for Google Play)
```bash
flutter build appbundle --release
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👤 Author

**Your Name**
- GitHub: [@AhmedBnSamy](https://github.com/AhmedBnSamy)

## 🙏 Acknowledgments

- [The Movie Database (TMDB)](https://www.themoviedb.org/) for providing the API
- Flutter team for the amazing framework
- All package authors for their excellent work

## 📞 Support

For support, email samy4118@gmail.com or open an issue in the repository.

---

**Made with ❤️ using Flutter**
