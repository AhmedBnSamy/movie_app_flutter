# ⚡ Quick Start Guide

Get your Movie App Flutter up and running in 5 minutes!

## 🎯 Prerequisites

- ✅ Flutter SDK (>=3.0.0) installed
- ✅ Android Studio / VS Code
- ✅ Android Emulator or Physical Device
- ✅ TMDB API Key

## 🚀 Installation (3 Steps)

### Step 1: Clone & Install Dependencies

```bash
cd movie_app_flutter
flutter pub get
```

### Step 2: Configure API Key

Open `lib/core/constants/api_constant.dart` and add your TMDB API key:

```dart
static const String apiKey = 'YOUR_TMDB_API_KEY_HERE';
```

**Get your free API key:** https://www.themoviedb.org/settings/api

### Step 3: Run the App

```bash
flutter run
```

That's it! 🎉

---

## 📱 What You'll See

1. **Home Screen**: List of popular movies with posters
2. **Movie Details**: Tap any movie to see full details
3. **Theme Toggle**: Switch between light and dark themes
4. **Images**: Movie posters and backdrops from TMDB

---

## 🔧 Common Commands

### Development
```bash
# Run app in debug mode
flutter run

# Hot reload (press 'r' in terminal)
r

# Hot restart (press 'R' in terminal)
R

# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

### Testing
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

### Build
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

### Clean
```bash
# Clean build files
flutter clean

# Get dependencies again
flutter pub get
```

---

## 🎨 Features at a Glance

| Feature | Status | Location |
|---------|--------|----------|
| Movie List | ✅ | Home Screen |
| Movie Details | ✅ | Details Screen |
| Image Loading | ✅ | All Screens |
| Dark Theme | ✅ | Settings/Toggle |
| Caching | ✅ | Background |
| Pagination | ✅ | Scroll to load more |

---

## 🐛 Quick Troubleshooting

### App won't build?
```bash
flutter clean
flutter pub get
flutter run
```

### Images not showing?
- Check internet connection
- Verify API key is correct
- Check `AndroidManifest.xml` has internet permission (already added)

### Gradle build fails?
```bash
cd android
./gradlew clean
cd ..
flutter run
```

### "JVM target" error?
Already fixed! Configuration in `android/build.gradle.kts` and `android/gradle.properties`

---

## 📚 Project Structure (Simplified)

```
lib/
├── core/                    # App-wide utilities
│   └── constants/
│       └── api_constant.dart   👈 PUT YOUR API KEY HERE
│
├── features/
│   └── movies/
│       ├── data/           # API & Database
│       └── presentation/   # UI Screens
│           ├── screens/
│           │   ├── list_screen.dart      # Home
│           │   └── detailsscreen.dart    # Details
│           └── widget/
│               └── movie_item.dart       # List Item
│
└── main.dart              # App Entry Point
```

---

## 🎯 Next Steps

1. **Explore the App**: Browse movies, check details, toggle theme
2. **Read Documentation**: See `README.md` for full details
3. **Make Changes**: Modify and see hot reload in action
4. **Add Features**: Check `CHANGELOG.md` for ideas
5. **Deploy**: Follow `DEPLOYMENT_CHECKLIST.md` when ready

---

## 💡 Pro Tips

- Use **hot reload** (press 'r') for instant UI updates
- Use **hot restart** (press 'R') for state reset
- Press 'p' to show performance overlay
- Press 'o' to toggle platform (Android/iOS simulation)
- Check `flutter doctor` if you face issues

---

## 🆘 Need Help?

1. **Documentation**: Check `README.md`
2. **Issues Fixed**: See `PROJECT_SUMMARY.md`
3. **Contributing**: Read `CONTRIBUTING.md`
4. **Deployment**: Follow `DEPLOYMENT_CHECKLIST.md`

---

## ✅ Verification Checklist

After running the app, verify:

- [ ] App launches successfully
- [ ] Movies list displays with images
- [ ] Scrolling loads more movies
- [ ] Tapping a movie shows details
- [ ] Movie details show image and info
- [ ] Theme toggle works
- [ ] No error messages in console

---

## 🎉 You're All Set!

Your Movie App Flutter is ready to go. Start exploring and building!

**Happy Coding! 🚀**

---

**Version**: 1.0.0 | **Last Updated**: November 8, 2025
