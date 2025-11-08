# Contributing to Movie App Flutter

Thank you for your interest in contributing to Movie App Flutter! We welcome contributions from the community.

## 📋 Table of Contents

- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Code Style](#code-style)
- [Project Structure](#project-structure)
- [Making Changes](#making-changes)
- [Testing](#testing)
- [Submitting Changes](#submitting-changes)
- [Bug Reports](#bug-reports)
- [Feature Requests](#feature-requests)

## 🚀 Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/movie_app_flutter.git
   cd movie_app_flutter
   ```
3. **Add the upstream repository**:
   ```bash
   git remote add upstream https://github.com/ORIGINAL_OWNER/movie_app_flutter.git
   ```

## 💻 Development Setup

1. **Install Flutter** (version >=3.0.0)
   - Follow the [official Flutter installation guide](https://docs.flutter.dev/get-started/install)

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Get a TMDB API Key**:
   - Sign up at [TMDB](https://www.themoviedb.org/)
   - Get your API key from [API Settings](https://www.themoviedb.org/settings/api)
   - Add it to `lib/core/constants/api_constant.dart`

4. **Run the app**:
   ```bash
   flutter run
   ```

## 🎨 Code Style

### Dart Code Style

Follow the [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines:

- Use `flutter_lints` package (already configured)
- Run the linter before committing:
  ```bash
  flutter analyze
  ```
- Format your code:
  ```bash
  flutter format .
  ```

### Naming Conventions

- **Files**: `lowercase_with_underscores.dart`
- **Classes**: `PascalCase`
- **Variables/Functions**: `camelCase`
- **Constants**: `camelCase` with `const` or `final`
- **Private members**: prefix with `_`

### Comments

- Use `///` for documentation comments
- Explain **why**, not just **what**
- Document all public APIs
- Keep comments up-to-date with code changes

## 🏗️ Project Structure

Follow the **Clean Architecture** pattern:

```
lib/
├── core/               # Core utilities and constants
├── features/           # Feature modules
│   └── movies/
│       ├── data/       # Data layer (API, models, repositories)
│       └── presentation/  # UI layer (screens, widgets, state)
└── them/              # Theme management
```

### Layer Responsibilities

- **Data Layer**: Handle API calls, data models, local storage
- **Domain Layer**: Business logic, entities, use cases
- **Presentation Layer**: UI components, state management

## 🔧 Making Changes

1. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```
   or for bug fixes:
   ```bash
   git checkout -b fix/bug-description
   ```

2. **Make your changes** following the code style guidelines

3. **Test your changes**:
   ```bash
   flutter test
   ```

4. **Commit your changes**:
   ```bash
   git add .
   git commit -m "type: brief description"
   ```

### Commit Message Format

Use conventional commits:

- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting)
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks

Examples:
```
feat: add search functionality
fix: resolve image caching issue
docs: update README with setup instructions
```

## 🧪 Testing

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/movies/movie_test.dart

# Run with coverage
flutter test --coverage
```

### Writing Tests

- Write tests for new features
- Update tests when modifying existing code
- Follow the AAA pattern (Arrange, Act, Assert)
- Use `bloc_test` for testing cubits/blocs
- Use `mocktail` for mocking dependencies

Example:
```dart
test('should return movie list when call is successful')() async {
  // Arrange
  when(() => mockRepository.getMovies())
      .thenAnswer((_) async => Right(tMovieList));
  
  // Act
  final result = await usecase(NoParams());
  
  // Assert
  expect(result, Right(tMovieList));
}));
```

## 📤 Submitting Changes

1. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create a Pull Request** on GitHub:
   - Provide a clear title and description
   - Reference any related issues
   - Add screenshots for UI changes
   - Ensure all checks pass

3. **Respond to feedback**:
   - Address review comments
   - Make requested changes
   - Push updates to the same branch

## 🐛 Bug Reports

When reporting bugs, please include:

- **Description**: Clear description of the issue
- **Steps to Reproduce**: Detailed steps to reproduce the bug
- **Expected Behavior**: What should happen
- **Actual Behavior**: What actually happens
- **Screenshots**: If applicable
- **Environment**:
  - Flutter version
  - Dart version
  - Device/Emulator
  - OS version

Use the bug report template when creating an issue.

## 💡 Feature Requests

When requesting features:

- Check if the feature already exists
- Clearly describe the feature and its benefits
- Provide use cases
- Include mockups/wireframes if applicable

## 📝 Code Review Process

All submissions require review:

1. At least one approval from a maintainer
2. All CI checks must pass
3. No merge conflicts
4. Code follows style guidelines
5. Tests are included and passing
6. Documentation is updated

## 🤝 Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Focus on the code, not the person
- Help create a positive environment

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [TMDB API Documentation](https://developers.themoviedb.org/3)

## ❓ Questions?

If you have questions:
- Check existing documentation
- Search for similar issues
- Open a discussion on GitHub
- Ask in pull request comments

---

Thank you for contributing! 🎉
