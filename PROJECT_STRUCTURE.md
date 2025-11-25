# FinFix - Project Structure Documentation

## Complete Folder Structure

```
finfix/
├── lib/
│   ├── core/                                    # Core functionality shared across features
│   │   ├── constants/                          # App-wide constants
│   │   ├── providers/                          # Core Riverpod providers
│   │   │   └── providers.dart                  # Firebase instances, repositories
│   │   ├── router/                             # Navigation
│   │   │   └── app_router.dart                 # GoRouter config with auth guards
│   │   └── utils/                              # Utility functions
│   │
│   ├── features/                               # Feature-based modules
│   │   │
│   │   ├── auth/                               # Authentication feature
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── firebase_auth_datasource.dart     # Firebase Auth operations
│   │   │   │   │   └── firestore_user_datasource.dart    # User Firestore operations
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository_impl.dart         # Auth repo implementation
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user_entity.dart                  # User model (Freezed)
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository.dart              # Auth repo interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── auth_providers.dart               # Auth state & controller
│   │   │       ├── screens/
│   │   │       │   └── login_screen.dart                 # Login with Google Sign-In
│   │   │       └── widgets/                              # Auth-related widgets
│   │   │
│   │   ├── transactions/                       # Transactions feature
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   └── firestore_transaction_datasource.dart  # Transaction Firestore ops
│   │   │   │   └── repositories/
│   │   │   │       └── transaction_repository_impl.dart       # Transaction repo impl
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── transaction_entity.dart           # Transaction model (Freezed)
│   │   │   │   └── repositories/
│   │   │   │       └── transaction_repository.dart       # Transaction repo interface
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── transaction_providers.dart        # Transaction state
│   │   │       └── screens/                              # Transaction screens
│   │   │
│   │   └── home/                               # Home feature
│   │       └── presentation/
│   │           └── screens/
│   │               └── home_screen.dart                   # Main home screen (protected)
│   │
│   ├── firebase_options.dart                   # Firebase configuration (generated)
│   └── main.dart                               # App entry point with Firebase init
│
├── android/                                    # Android platform
│   └── app/
│       ├── google-services.json               # Firebase Android config (generated)
│       └── build.gradle                       # Android build configuration
│
├── ios/                                       # iOS platform
│   └── Runner/
│       └── GoogleService-Info.plist          # Firebase iOS config (generated)
│
├── web/                                       # Web platform
│   └── index.html                            # Web entry with Firebase config
│
├── test/                                      # Tests
│   └── widget_test.dart                      # Sample widget test
│
├── .gitignore                                # Git ignore rules
├── analysis_options.yaml                     # Dart analyzer configuration
├── pubspec.yaml                              # Dependencies and project config
├── README.md                                 # Project documentation
└── FIREBASE_SETUP.md                         # Firebase setup guide
```

## Key Files Explained

### Core Files

**`lib/main.dart`**
- App entry point
- Initializes Firebase
- Wraps app with ProviderScope (Riverpod)
- Sets up MaterialApp with GoRouter

**`lib/core/router/app_router.dart`**
- GoRouter configuration
- Auth guard logic (redirects based on auth state)
- Route definitions: /splash, /login, /home

**`lib/core/providers/providers.dart`**
- Core dependency injection
- Firebase instance providers
- Repository providers
- Datasource providers

### Auth Feature

**Domain Layer:**
- `user_entity.dart`: Immutable user model with Freezed
- `auth_repository.dart`: Abstract interface for auth operations

**Data Layer:**
- `firebase_auth_datasource.dart`: Google Sign-In, sign out, auth state
- `firestore_user_datasource.dart`: Save/retrieve user data from Firestore
- `auth_repository_impl.dart`: Implements auth repository interface

**Presentation Layer:**
- `auth_providers.dart`: Riverpod providers for auth state & controller
- `login_screen.dart`: UI for Google Sign-In button

### Transactions Feature

**Domain Layer:**
- `transaction_entity.dart`: Transaction model with type (income/expense)
- `transaction_repository.dart`: CRUD operations interface

**Data Layer:**
- `firestore_transaction_datasource.dart`: Firestore operations for transactions
- `transaction_repository_impl.dart`: Repository implementation

**Presentation Layer:**
- `transaction_providers.dart`: Stream of user's transactions
- Transaction screens (to be expanded)

### Home Feature

**`home_screen.dart`**
- Protected screen (requires authentication)
- Displays user info and balance
- Lists recent transactions
- Sign-out option

## Data Flow

### Authentication Flow
```
User clicks "Sign in with Google"
    ↓
LoginScreen → authController.signInWithGoogle()
    ↓
AuthController → authRepository.signInWithGoogle()
    ↓
AuthRepositoryImpl → firebaseAuthDataSource.signInWithGoogle()
    ↓
Firebase Auth (Google Sign-In) → Returns user
    ↓
Save to Firestore via firestoreUserDataSource
    ↓
authStateProvider notifies listeners
    ↓
GoRouter redirect → Home screen
```

### Transaction Loading Flow
```
User authenticated
    ↓
HomeScreen widget builds
    ↓
Watches transactionsProvider
    ↓
TransactionsProvider calls repository.getTransactions(userId)
    ↓
Repository queries Firestore subcollection: users/{userId}/transactions
    ↓
Stream of transactions → UI updates reactively
```

## State Management Pattern

Using **Riverpod** with these patterns:

1. **Provider**: For dependencies (repositories, datasources)
2. **StreamProvider**: For real-time data (auth state, transactions)
3. **Controller Pattern**: For business logic (AuthController, TransactionController)

## Navigation Pattern

**GoRouter with Auth Guard:**
- Watches `authStateProvider`
- Redirects unauthenticated users to `/login`
- Redirects authenticated users from `/login` to `/home`
- Shows `/splash` while loading

## Code Generation

Uses **Freezed** for immutable models:
- Generates `copyWith`, `toString`, `==`, `hashCode`
- JSON serialization support
- Union types and sealed classes

Run code generation:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Best Practices Implemented

1. **Separation of Concerns**: Clean architecture layers
2. **Dependency Injection**: Via Riverpod providers
3. **Immutability**: Using Freezed for entities
4. **Type Safety**: Strong typing throughout
5. **Async Handling**: Proper Future/Stream handling
6. **Error Handling**: Try-catch blocks in datasources
7. **Single Responsibility**: Each class has one job
8. **Interface Segregation**: Repository abstractions in domain

## Future Enhancements

- Add use cases layer for complex business logic
- Implement error handling with Either types
- Add dependency injection container
- Create base classes for common functionality
- Add logging and analytics
- Implement caching layer
- Add offline support with local database
