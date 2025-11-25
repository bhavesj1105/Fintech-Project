# FinFix

A production-ready Flutter financial application with Firebase backend, featuring clean architecture, Riverpod state management, and Google Sign-In authentication.

## Features

- 🔐 **Firebase Authentication** with Google Sign-In
- 📊 **Cloud Firestore** for user data and transactions
- 🏗️ **Clean Architecture** (Data/Domain/Presentation layers)
- 🎯 **Riverpod** for state management
- 🧭 **GoRouter** for navigation with auth guards
- 🎨 **Material Design 3** UI
- 📱 **Multi-platform** support (Android, iOS, Web, macOS)

## Project Structure

```
finfix/
├── lib/
│   ├── core/
│   │   ├── constants/        # App constants
│   │   ├── providers/        # Core providers (Firebase instances, repositories)
│   │   ├── router/          # GoRouter configuration with auth guards
│   │   └── utils/           # Utility functions
│   │
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   │   ├── datasources/      # Firebase Auth & Firestore datasources
│   │   │   │   └── repositories/     # Repository implementations
│   │   │   ├── domain/
│   │   │   │   ├── entities/         # User entity (Freezed)
│   │   │   │   └── repositories/     # Repository interfaces
│   │   │   └── presentation/
│   │   │       ├── providers/        # Auth providers & controllers
│   │   │       ├── screens/          # Login screen
│   │   │       └── widgets/          # Auth-related widgets
│   │   │
│   │   ├── transactions/
│   │   │   ├── data/
│   │   │   │   ├── datasources/      # Firestore transactions datasource
│   │   │   │   └── repositories/     # Repository implementations
│   │   │   ├── domain/
│   │   │   │   ├── entities/         # Transaction entity (Freezed)
│   │   │   │   └── repositories/     # Repository interfaces
│   │   │   └── presentation/
│   │   │       ├── providers/        # Transaction providers
│   │   │       └── screens/          # Transaction screens
│   │   │
│   │   └── home/
│   │       └── presentation/
│   │           └── screens/          # Home screen (protected)
│   │
│   ├── firebase_options.dart         # Firebase configuration
│   └── main.dart                     # App entry point
│
├── android/              # Android-specific code
├── ios/                 # iOS-specific code
├── web/                 # Web-specific code
├── test/                # Test files
├── pubspec.yaml         # Dependencies
└── FIREBASE_SETUP.md    # Detailed Firebase setup guide
```

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Node.js and npm (for Firebase CLI)
- Firebase project
- Android Studio / Xcode (for mobile development)

## Getting Started

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Firebase

**Important:** You must configure Firebase before running the app.

See [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed instructions.

Quick setup:
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Login and configure
firebase login
flutterfire configure
```

### 3. Generate Code (Freezed models)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the App

```bash
flutter run
```

## Architecture

This project follows **Clean Architecture** principles:

### Domain Layer
- **Entities**: Business models (UserEntity, TransactionEntity)
- **Repositories**: Abstract interfaces defining business operations
- Pure Dart, no Flutter dependencies

### Data Layer
- **Datasources**: Direct communication with Firebase (Auth, Firestore)
- **Repositories**: Concrete implementations of domain repositories
- Handles data transformation and error handling

### Presentation Layer
- **Screens**: UI components
- **Providers**: Riverpod providers for state management
- **Widgets**: Reusable UI components

## State Management

Using **Riverpod** for:
- Dependency injection
- State management
- Async data handling
- Provider composition

Key providers:
- `authStateProvider`: Streams auth state changes
- `currentUserProvider`: Current authenticated user
- `transactionsProvider`: User's transactions stream
- `authControllerProvider`: Auth operations (sign in/out)

## Navigation

**GoRouter** with auth guards:
- `/splash`: Loading screen while checking auth
- `/login`: Login screen (public)
- `/home`: Home screen (protected, requires auth)

Auth logic automatically redirects:
- Unauthenticated users → Login
- Authenticated users → Home

## Firebase Structure

### Firestore Database

```
users (collection)
  └── {userId} (document)
      ├── uid: string
      ├── email: string
      ├── displayName: string
      ├── photoUrl: string
      ├── createdAt: timestamp
      └── transactions (subcollection)
          └── {transactionId} (document)
              ├── title: string
              ├── amount: number
              ├── type: "income" | "expense"
              ├── category: string
              ├── description: string
              ├── date: timestamp
              └── createdAt: timestamp
```

## Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

### macOS
```bash
flutter build macos --release
```

## Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## Key Dependencies

- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication
- `cloud_firestore`: Database
- `google_sign_in`: Google authentication
- `flutter_riverpod`: State management
- `go_router`: Routing and navigation
- `freezed`: Immutable data classes
- `intl`: Internationalization and formatting

## Troubleshooting

### Common Issues

1. **Firebase not configured**: Run `flutterfire configure`
2. **Google Sign-In fails on Android**: Add SHA-1 certificate to Firebase Console
3. **Build errors**: Run `flutter clean && flutter pub get`
4. **Freezed errors**: Run `dart run build_runner build --delete-conflicting-outputs`

See [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed troubleshooting.

## Next Steps

- [ ] Add transaction CRUD operations
- [ ] Implement categories management
- [ ] Add charts and analytics
- [ ] Implement budget tracking
- [ ] Add expense reports
- [ ] Implement data export
- [ ] Add notifications
- [ ] Implement offline support
- [ ] Add unit and integration tests
- [ ] Add CI/CD pipeline

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Riverpod Documentation](https://riverpod.dev/)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## License

This project is for educational purposes.
