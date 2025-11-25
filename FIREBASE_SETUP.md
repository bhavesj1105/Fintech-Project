# Firebase Setup Instructions

## Prerequisites

1. Install Node.js and npm
2. Install Firebase CLI: `npm install -g firebase-tools`
3. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`

## Setup Steps

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name: `finfix` (or your preferred name)
4. Follow the setup wizard

### 2. Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Enable **Google Sign-In** provider
4. Add your support email

### 3. Enable Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Start in **test mode** (you can update security rules later)
4. Choose a location closest to your users

### 4. Configure Firestore Security Rules

Update your Firestore security rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // User documents
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow write: if request.auth != null && request.auth.uid == userId;
      
      // Nested transactions collection
      match /transactions/{transactionId} {
        allow read: if request.auth != null && request.auth.uid == userId;
        allow write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

### 5. Generate Firebase Configuration

Run the FlutterFire CLI to generate `firebase_options.dart`:

```bash
# Login to Firebase
firebase login

# Configure FlutterFire
flutterfire configure
```

This will:
- Create a Firebase project (or select existing)
- Register your app for Android, iOS, Web, macOS
- Generate `lib/firebase_options.dart` with all platform configurations

### 6. Platform-Specific Setup

#### Android

1. Make sure `android/app/google-services.json` is created (done by flutterfire configure)
2. Update `android/app/build.gradle`:
   - Minimum SDK version should be 21 or higher

#### iOS

1. Make sure `ios/Runner/GoogleService-Info.plist` is created
2. Update `ios/Podfile`:
   - Platform should be iOS 12.0 or higher
3. Run: `cd ios && pod install`

#### Web

Update `web/index.html` if needed (FlutterFire CLI does this automatically)

### 7. Install Dependencies

```bash
flutter pub get
```

### 8. Run Code Generation (for Freezed models)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 9. Run the App

```bash
flutter run
```

## Testing

### Test User Authentication

1. Run the app
2. Click "Sign in with Google"
3. Select a Google account
4. You should be redirected to the Home screen

### Verify Firestore Setup

1. Sign in to the app
2. Check Firebase Console > Firestore Database
3. You should see a new document in `users` collection with your user ID

## Troubleshooting

### Common Issues

**"FirebaseOptions not configured"**
- Run `flutterfire configure` again
- Make sure `firebase_options.dart` exists

**"Google Sign-In failed"**
- Check that Google Sign-In is enabled in Firebase Console
- Verify SHA-1 certificate is added for Android (see below)

**Android: Google Sign-In not working**
- Get SHA-1 fingerprint: `cd android && ./gradlew signingReport`
- Add SHA-1 to Firebase Console > Project Settings > Your apps > Android app

**iOS: Build fails**
- Make sure to run `pod install` in ios directory
- Update CocoaPods: `sudo gem install cocoapods`

## Next Steps

1. Update Firestore security rules for production
2. Add more features (add/edit/delete transactions)
3. Implement error handling and loading states
4. Add analytics and crash reporting
5. Test on physical devices

## Resources

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Riverpod Documentation](https://riverpod.dev/)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
