# 🎬 Cinemate - Movie Discovery App

> A beautiful, feature-rich Flutter application for discovering, exploring, and managing your favorite movies with a premium user experience.

[![Flutter](https://img.shields.io/badge/Flutter-3.24.5-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## ✨ Features

### 🚀 **Core Functionality**
- **Movie Discovery**: Browse trending, popular, and top-rated movies
- **Advanced Search**: Find movies by title, genre, or keywords
- **Movie Details**: Comprehensive information with cast, crew, and ratings
- **Video Playback**: In-app trailer viewing with YouTube integration
- **Favorites System**: Save and manage your favorite movies
- **Offline Support**: Cached movie data for seamless browsing

### 🎨 **User Experience**
- **Smooth Onboarding**: 3-page animated introduction to app features
- **Authentication System**: Complete login, signup, and password recovery
- **Professional UI**: Material 3 design with custom gradients and animations
- **Category Pages**: Dedicated screens for trending, popular, and top-rated movies
- **Responsive Design**: Optimized for all screen sizes and orientations
- **Dark Theme**: Eye-friendly design perfect for movie browsing

### 🔥 **Premium Features**
- **Animated Splash Screen**: Professional app launch experience
- **Gradient Themes**: Beautiful purple-to-cyan color schemes
- **Smooth Animations**: Fade, slide, and scale transitions throughout
- **Loading States**: Elegant shimmer effects and progress indicators
- **Error Handling**: User-friendly error messages and retry mechanisms
- **Navigation Flow**: Intuitive app navigation with smooth transitions

## 🏗️ Architecture

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── movie.dart
│   ├── cast.dart
│   └── video.dart
├── providers/                # State management
│   ├── movie_provider.dart
│   ├── auth_provider.dart
│   ├── favorites_provider.dart
│   └── movie_detail_provider.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── movie_detail_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   └── forgot_password_screen.dart
│   └── categories/
│       ├── trending_movies_screen.dart
│       ├── popular_movies_screen.dart
│       └── top_rated_movies_screen.dart
├── widgets/                  # Reusable components
│   ├── movie_card.dart
│   ├── featured_movie_card.dart
│   ├── movie_list_horizontal.dart
│   └── cast_card.dart
└── services/                 # External services
    └── tmdb_api_service.dart
```

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK**: 3.24.5 or higher
- **Dart SDK**: 3.0 or higher
- **Android Studio** / **VS Code** with Flutter extensions
- **Git** for version control

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/cinemate.git
   cd cinemate
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up TMDB API**
   - Get your API key from [The Movie Database (TMDB)](https://www.themoviedb.org/settings/api)
   - Create a file `lib/config/api_config.dart`:
   ```dart
   class ApiConfig {
     static const String apiKey = 'YOUR_TMDB_API_KEY_HERE';
     static const String baseUrl = 'https://api.themoviedb.org/3';
     static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
   }
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (macOS required)
flutter build ios --release
```

## 🔧 Configuration

### API Setup
The app uses The Movie Database (TMDB) API for movie data:
- **Base URL**: `https://api.themoviedb.org/3`
- **Authentication**: Bearer token
- **Rate Limiting**: Respected as per TMDB guidelines

### Firebase Setup (Optional)
For enhanced authentication features:
1. Create a Firebase project
2. Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
3. Enable Authentication in Firebase Console

## 📦 Dependencies

### Core Packages
```yaml
flutter: sdk: flutter
provider: ^6.1.2              # State management
http: ^1.2.2                  # API requests
cached_network_image: ^3.4.1  # Image caching
shared_preferences: ^2.3.2    # Local storage
```

### UI Packages
```yaml
carousel_slider: ^5.0.0       # Image carousels
shimmer: ^3.0.0              # Loading animations
flutter_rating_bar: ^4.0.1   # Star ratings
smooth_page_indicator: ^1.2.1 # Page indicators
font_awesome_flutter: ^10.7.0 # Icons
```

### Video & Animation
```yaml
youtube_player_flutter: ^9.1.1 # Video playback
lottie: ^3.1.2                # Animations
```

## 🎯 Project Structure

### State Management
- **Provider Pattern**: Clean separation of business logic and UI
- **Multiple Providers**: Specialized providers for different features
- **Reactive UI**: Automatic updates when data changes

### API Integration
- **TMDB Service**: Centralized API communication
- **Error Handling**: Robust error management with user feedback
- **Caching Strategy**: Efficient data caching for offline support

### Navigation
- **Named Routes**: Clean navigation structure
- **Deep Linking**: Support for direct screen access
- **Smooth Transitions**: Custom page transitions

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork the repository**
2. **Create your feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Commit your changes**
   ```bash
   git commit -m 'Add some amazing feature'
   ```
4. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```
5. **Open a Pull Request**

### Code Style
- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable and function names
- Add comments for complex logic
- Ensure all tests pass before submitting

## 📋 Todo

- [ ] **Watchlist Feature**: Save movies to watch later
- [ ] **User Profiles**: Personalized user accounts
- [ ] **Movie Reviews**: User-generated reviews and ratings
- [ ] **Social Features**: Share movies with friends
- [ ] **Offline Mode**: Full offline movie browsing
- [ ] **Push Notifications**: New releases and recommendations
- [ ] **Advanced Filters**: Filter by genre, year, rating, etc.
- [ ] **Internationalization**: Multi-language support

## 🐛 Known Issues

- **YouTube Player**: Occasional loading delays on slower connections
- **Search Performance**: Minor delays with large result sets
- **Cache Management**: Manual cache clearing not yet implemented

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **The Movie Database (TMDB)** for providing the comprehensive movie API
- **Flutter Team** for the amazing framework
- **Material Design** for the beautiful design system
- **Open Source Community** for the excellent packages used

## 📞 Contact

**Developer**: Your Name  
**Email**: your.email@example.com  
**GitHub**: [@yourusername](https://github.com/yourusername)  
**LinkedIn**: [Your Profile](https://linkedin.com/in/yourprofile)

---

<div align="center">
  <p>Made with ❤️ and Flutter</p>
  <p>⭐ Star this repo if you found it helpful!</p>
</div>
