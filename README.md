<div align="center">

# 📚 StudySync

### *Focus. Track. Succeed.*

A modern, feature-rich study tracking application built with Flutter and Firebase that helps students stay focused, track their study sessions, and achieve their academic goals.

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

</div>

---

## ✨ Features

### 🎯 **Focus Timer**
- **Distraction Tracking**: Automatically detects when you switch away from the app during study sessions
- **Real-time Timer**: Accurate session tracking with pause/resume functionality
- **Focus Analytics**: Track your distraction count and maintain perfect focus streaks
- **Session Completion**: Celebrate your achievements with completion statistics

### 📊 **Study Analytics**
- **Session History**: View all your past study sessions with detailed information
- **Time Tracking**: Monitor total study time, session duration, and productivity trends
- **Category Organization**: Organize sessions by subject (Math, Science, History, etc.)
- **Performance Insights**: Get insights into your study patterns and focus quality

### 🎨 **Beautiful UI/UX**
- **Modern Design**: Clean, intuitive interface with smooth animations
- **Dark Mode**: Full dark mode support for comfortable late-night studying
- **Gradient Themes**: Beautiful purple gradient color scheme (#6C5CE7 to #74B9FF)
- **Responsive Layout**: Optimized for all screen sizes
- **Smooth Animations**: Delightful micro-interactions and page transitions

### 💡 **Daily Motivation**
- **Inspirational Quotes**: Get daily motivational quotes from the Quotable API
- **Fallback System**: Built-in quote collection for offline access
- **Smart Caching**: Efficient quote delivery with minimal API calls

### 🔐 **Authentication & Security**
- **Firebase Auth**: Secure email/password authentication
- **User Profiles**: Personalized experience for each user
- **Data Privacy**: Your study data is securely stored in Firebase Firestore

### 📱 **Cross-Platform**
- **Android**: Full Android support
- **iOS**: Ready for iOS deployment
- **Web**: Web platform support
- **Desktop**: Windows, macOS, and Linux support

---

## 🏗️ Architecture

StudySync follows **Clean Architecture** principles with a well-organized project structure:

```
lib/
├── core/
│   ├── theme/
│   │   └── app_theme.dart          # Light & Dark theme definitions
│   └── utils/
│       └── animations.dart          # Reusable animation utilities
├── models/
│   └── study_session.dart           # Study session data model
├── providers/
│   ├── auth_provider.dart           # Authentication state management
│   ├── study_provider.dart          # Study session state management
│   └── theme_provider.dart          # Theme state management
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart        # Login interface
│   │   └── signup_screen.dart       # Registration interface
│   ├── home/
│   │   └── home_screen.dart         # Main dashboard
│   └── study/
│       ├── create_session_screen.dart  # Session creation
│       └── focus_timer_screen.dart     # Focus timer interface
├── services/
│   ├── firebase_service.dart        # Firebase operations
│   └── quote_service.dart           # Daily quotes API
├── widgets/
│   ├── common/
│   │   └── animated_button.dart     # Reusable animated button
│   └── home/
│       ├── quote_card.dart          # Daily quote display
│       ├── stats_card.dart          # Statistics cards
│       ├── quick_actions.dart       # Quick action buttons
│       └── recent_sessions.dart     # Recent sessions list
└── main.dart                        # App entry point
```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform UI framework |
| **Firebase Core** | Firebase SDK initialization |
| **Firebase Auth** | User authentication |
| **Cloud Firestore** | NoSQL cloud database |
| **Provider** | State management |
| **HTTP** | API requests for quotes |
| **Intl** | Date/time formatting |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=2.17.0 <4.0.0)
- Dart SDK
- Firebase account
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/adeshpatel700-rgb/studysync.git
   cd studysync
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   
   ⚠️ **Important**: Firebase configuration files are not included in this repository for security reasons.
   
   Follow the detailed setup instructions in [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
   
   Quick setup:
   ```bash
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Login to Firebase
   firebase login
   
   # Configure your project
   flutterfire configure
   ```

4. **Run the app**
   ```bash
   # Run on connected device/emulator
   flutter run
   
   # Run in release mode
   flutter run --release
   ```

---

## 📱 Key Features Explained

### Focus Timer with Distraction Detection

The app uses Flutter's `WidgetsBindingObserver` to detect when users switch away from the app during study sessions:

```dart
@override
void didChangeAppLifecycleState(AppLifecycleState state) {
  if (state == AppLifecycleState.paused && _isRunning) {
    _hasLeftApp = true;
    _appSwitchCount++;
    _showDistractedDialog();
  }
}
```

This helps students:
- ✅ Stay accountable to their study goals
- ✅ Identify distraction patterns
- ✅ Build better focus habits
- ✅ Achieve "Perfect Focus" sessions (0 distractions)

### State Management with Provider

StudySync uses the Provider pattern for efficient state management:

- **AuthProvider**: Manages user authentication state
- **StudyProvider**: Handles study session CRUD operations
- **ThemeProvider**: Controls light/dark mode switching

### Firestore Data Structure

```javascript
users/{userId}/sessions/{sessionId}
{
  userId: string,
  title: string,
  description: string,
  startTime: timestamp,
  endTime: timestamp,
  duration: number,        // in minutes
  category: string,
  isCompleted: boolean
}
```

---

## 🎨 Design System

### Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Primary Purple | `#6C5CE7` | Buttons, accents, branding |
| Secondary Blue | `#74B9FF` | Gradients, secondary elements |
| Accent Yellow | `#FFD93D` | Highlights, achievements |
| Success Green | `#00B894` | Success states, perfect focus |
| Error Red | `#E17055` | Errors, warnings |

### Typography

- **Primary Font**: System default (San Francisco on iOS, Roboto on Android)
- **Monospace**: Used for timer display
- **Font Weights**: 400 (regular), 500 (medium), 600 (semibold), 700 (bold)

---

## 🔒 Security & Privacy

- ✅ Firebase configuration files are **gitignored** and not committed
- ✅ User passwords are securely hashed by Firebase Auth
- ✅ Firestore security rules ensure users can only access their own data
- ✅ API keys are stored in environment-specific configuration files

**Recommended Firestore Security Rules:**

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/sessions/{sessionId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.15.1      # Firebase initialization
  firebase_auth: ^4.9.0       # Authentication
  cloud_firestore: ^4.8.5     # Database
  provider: ^6.0.5            # State management
  http: ^1.1.0                # HTTP requests
  intl: ^0.18.1               # Internationalization
  cupertino_icons: ^1.0.6     # iOS icons

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0       # Linting rules
```

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines

- Follow Flutter's [style guide](https://dart.dev/guides/language/effective-dart/style)
- Write meaningful commit messages
- Add comments for complex logic
- Test your changes thoroughly
- Update documentation as needed

---

## 🗺️ Roadmap

### Upcoming Features

- [ ] **Advanced Analytics Dashboard**
  - Weekly/monthly study trends
  - Category-wise time distribution
  - Focus quality graphs
  
- [ ] **Pomodoro Timer**
  - Customizable work/break intervals
  - Auto-start next session
  - Break reminders

- [ ] **Study Goals**
  - Set daily/weekly study targets
  - Progress tracking
  - Achievement badges

- [ ] **Social Features**
  - Study groups
  - Leaderboards
  - Friend challenges

- [ ] **Export & Sharing**
  - Export study reports (PDF/CSV)
  - Share achievements on social media
  - Calendar integration

- [ ] **Offline Mode**
  - Local data caching
  - Sync when online
  - Offline-first architecture

---

## 🐛 Known Issues

- Statistics tab is currently a placeholder (Coming soon!)
- Profile edit functionality is not yet implemented
- iOS GoogleService-Info.plist needs to be configured manually

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Adesh Patel**

- GitHub: [@adeshpatel700-rgb](https://github.com/adeshpatel700-rgb)
- Repository: [studysync](https://github.com/adeshpatel700-rgb/studysync)

---

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev) - Amazing cross-platform framework
- [Firebase](https://firebase.google.com) - Backend infrastructure
- [Quotable API](https://github.com/lukePeavey/quotable) - Motivational quotes
- [Provider Package](https://pub.dev/packages/provider) - State management
- Flutter community for excellent packages and resources

---

## 📞 Support

If you encounter any issues or have questions:

1. Check the [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for configuration help
2. Search existing [Issues](https://github.com/adeshpatel700-rgb/studysync/issues)
3. Create a new issue with detailed information
4. Contact the maintainer

---

<div align="center">

### ⭐ Star this repo if you find it helpful!

**Made with ❤️ and Flutter**

</div>
