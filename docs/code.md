# Key Change Entertainment - Codebase Documentation

## Project Overview

**Key Change Entertainment** is a Flutter mobile application for music streaming and entertainment. It provides features for browsing music by mood, playing music, managing playlists, viewing photos, user authentication, subscription management, and in-app purchases.

### Song Counts at a Glance

| | Demo (Free) | Full (Paid) |
|---|-------------|-------------|
| **Total Songs** | 4 | 7 |
| **Exclusive Songs** | 0 | 3 |
| **Playlist Songs** | 0 | 5 |

## Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter (Dart SDK >=3.8.0 <4.0.0) |
| State Management | GetX |
| Routing | GoRouter |
| Backend/Auth | Firebase (Firebase Auth, Cloud Firestore) |
| In-App Purchases | in_app_purchase |
| Audio Playback | audioplayers |
| Video Playback | video_player |
| Code Generation | Freezed, json_serializable |
| UI Utilities | flutter_screenutil, flutter_svg, flutter_staggered_animations |
| Local Storage | SharedPreferences |

## Project Structure

```
lib/
├── app.dart                    # Root app widget with theme and routing setup
├── main.dart                   # Entry point - Firebase init, theme init, IAP init
├── firebase_options.dart       # Firebase configuration (auto-generated)
│
├── config/
│   ├── routes/
│   │   ├── router.dart         # GoRouter configuration (main routes)
│   │   └── app_shell_router.dart  # StatefulShellRoute for bottom navigation
│   └── theme/
│       ├── app_theme.dart      # Theme data builder
│       ├── app_colors.dart     # Color constants
│       ├── app_typography.dart # Typography definitions
│       ├── light/              # Light theme colors
│       └── dark/               # Dark theme colors
│
├── core/
│   ├── components/             # Reusable UI components
│   │   ├── app_bar.dart
│   │   ├── primary_button.dart
│   │   ├── primary_text_field.dart
│   │   ├── smooth_corner/      # Custom rounded corner widgets
│   │   ├── dotted_border/      # Custom dotted border widgets
│   │   └── ...
│   ├── constants/
│   │   ├── constants.dart      # App-wide constants
│   │   └── app_assets.dart     # Asset path constants
│   ├── database/
│   │   └── database.dart       # Firestore database singleton
│   ├── extensions/             # Dart extension methods
│   ├── helper/
│   │   ├── app_utils.dart      # Utility functions
│   │   └── input_validators.dart
│   ├── managers/
│   │   ├── theme_manager.dart  # Theme mode management (light/dark)
│   │   └── cache_manager.dart  # SharedPreferences wrapper
│   ├── models/                 # Core data models
│   ├── services/
│   │   ├── auth_service.dart   # Firebase Auth operations
│   │   └── iap_service.dart    # In-App Purchase handling
│   └── utils/
│       ├── toastification.dart # Toast notifications
│       ├── network_call.dart   # Network utilities
│       └── custom_input_formatter.dart
│
└── modules/
    ├── auth/                   # Authentication module
    │   ├── controllers/
    │   │   ├── sign_in_controller.dart
    │   │   └── sign_up_controller.dart
    │   ├── models/
    │   │   └── user_model.dart  # Freezed user model
    │   ├── presentation/
    │   │   ├── views/          # Sign in, sign up, forgot password views
    │   │   ├── widgets/        # Auth-specific widgets
    │   │   └── modals/         # Theme mode modal
    │   └── repository/
    │       └── auth_repository.dart
    │
    ├── dashboard/              # Main dashboard with bottom navigation
    │   └── presentation/
    │       ├── views/
    │       │   └── dashboard_view.dart
    │       └── widgets/
    │           └── product_sheet.dart
    │
    ├── home/                   # Home screen with featured music
    │   └── presentation/
    │       ├── views/
    │       │   └── home_view.dart
    │       └── widgets/
    │           └── theme_mode_switch.dart
    │
    ├── music/                  # Music browsing and playlists
    │   └── presentation/
    │       └── views/
    │           ├── music_view.dart
    │           └── playlist_detail_view.dart
    │
    ├── music_player/           # Audio player functionality
    │   ├── controllers/
    │   │   └── music_player_controller.dart
    │   ├── models/
    │   │   └── music_player/
    │   │       └── music_player_model.dart  # Freezed model
    │   └── presentation/
    │       ├── views/
    │       │   └── music_player.dart
    │       ├── widgets/
    │       │   ├── mini_player.dart
    │       │   └── music_control_bar.dart
    │       └── modals/
    │           └── upload_image_modal.dart
    │
    ├── photos/                 # Photo gallery
    │   ├── controllers/
    │   │   └── photo_controller.dart
    │   └── presentation/
    │       └── views/
    │           └── photo_view.dart
    │
    ├── settings/               # App settings
    │   ├── controllers/
    │   │   ├── appearance_and_personalization_controller.dart
    │   │   ├── change_password_controller.dart
    │   │   └── playback_and_audio_controller.dart
    │   └── presentation/
    │       └── views/
    │           ├── settings_view.dart
    │           ├── account_information.dart
    │           ├── appearance_and_personalization.dart
    │           ├── change_password.dart
    │           ├── playback_and_audio.dart
    │           ├── privacy_policy.dart
    │           ├── faq.dart
    │           └── support_center.dart
    │
    ├── splash/                 # Splash screen
    │   └── splash_view.dart
    │
    └── subscription/           # Subscription management
        ├── controllers/
        │   └── subscription_controller.dart
        └── presentation/
            ├── views/
            │   ├── subscription_view.dart
            │   └── demo_songs_view.dart
            └── widgets/
                ├── plan_card.dart
                ├── demo_songs_widget.dart
                └── success_dialog.dart
```

## Architecture

### Feature-Based Module Architecture

The app follows a **feature-based modular architecture** where each feature is organized into its own module directory under `lib/modules/`. Each module typically contains:

- `controllers/` - GetX controllers for state management
- `models/` - Data models (often using Freezed for immutability)
- `presentation/` - UI layer
  - `views/` - Full page views
  - `widgets/` - Feature-specific widgets
  - `modals/` - Bottom sheets and dialogs
- `repository/` - Data access layer (some modules)

### Core Layer

The `lib/core/` directory contains shared utilities, services, and components used across all modules:

- **components/** - Reusable UI widgets (buttons, text fields, cards, etc.)
- **constants/** - App-wide constants
- **database/** - Firestore database singleton
- **extensions/** - Dart extension methods for common types
- **helper/** - Utility functions and validators
- **managers/** - Singleton managers (theme, cache)
- **models/** - Shared data models
- **services/** - Core services (auth, IAP)
- **utils/** - Utility helpers

### Singleton Pattern

Several core services use the singleton pattern:

```dart
// Example from cache_manager.dart
class CacheManager {
  CacheManager._();
  static CacheManager? _instance;
  static CacheManager get instance {
    _instance ??= CacheManager._();
    return _instance!;
  }
}
```

Used by: `Database`, `AuthService`, `CacheManager`, `IAPService`

## Routing

### Router Configuration

Routing is managed by **GoRouter** with a shell route pattern for bottom navigation.

**Main Routes** (`lib/config/routes/router.dart`):
- `/splash` - Splash screen (initial location)
- `/sign-in` - Sign in page
  - `/sign-in/sign-up` - Sign up page
  - `/sign-in/forgot-password` - Password recovery
- `/subscription` - Subscription page
  - `/subscription/demo-songs` - Demo songs

**Shell Routes** (`lib/config/routes/app_shell_router.dart`):

The app uses `StatefulShellRoute.indexedStack` with 4 branches:

| Index | Path | View |
|-------|------|------|
| 0 | `/home` | HomeView |
| 1 | `/music` | MusicView |
| 2 | `/photo` | PhotoView |
| 3 | `/settings` | SettingsView |

The dashboard (index 2 in bottom nav) opens a product sheet instead of navigating.

### Navigation Pattern

```dart
// Named navigation with extra data
context.pushNamed(
  MusicPlayer.name,
  extra: MusicPlayerModel(
    musicList: musicList,
    currentIndex: index,
  ),
);
```

## State Management

The app uses **GetX** (`get: ^4.7.3`) for state management:

```dart
// Controller example
class ThemeManager extends GetxController {
  late ThemeMode _themeMode;
  
  void updateThemeMode(ThemeMode mode) {
    _themeMode = mode;
    update(); // Triggers GetBuilder rebuild
  }
}
```

Controllers are typically registered with `Get.put()` or `Get.lazyPut()` and accessed via `Get.find()`.

## Authentication

### Firebase Auth

**AuthService** (`lib/core/services/auth_service.dart`) provides:
- Email/password sign in and sign up
- Google Sign-In
- Password reset
- Password change
- Sign out

### Auth Flow

1. Splash screen plays video, then checks auth state
2. Unauthenticated users → `/sign-in`
3. Authenticated + active subscription → `/home`
4. Authenticated + no/expired subscription → `/subscription`
5. After Google sign-in: same subscription check applies — active → `/home`, else → `/subscription`

### User Model

```dart
@Freezed(toJson: true, fromJson: true)
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String fullName,
    required String email,
    String? subscriptionPlan,
    DateTime? subscriptionStartDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;
}
```

## Database

### Firestore

**Database** singleton (`lib/core/database/database.dart`) provides typed Firestore access:

```dart
CollectionReference<UserModel> get users => FirebaseFirestore.instance
    .collection('users')
    .withConverter(
      fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
      toFirestore: (user, _) => user.toJson(),
    );
```

Methods: `getUserById()`, `updateUser()`

## In-App Purchases

**IAPService** (`lib/core/services/iap_service.dart`) manages subscriptions:

| Product ID | Type |
|------------|------|
| `silver_plan` | One-time purchase |
| `gold_plan` | Subscription |
| `platinum_plan` | Subscription |

### Test Build Flag

`AppConstants.testBuild` (`lib/core/constants/constants.dart`) controls testing mode:

| Value | Behavior |
|-------|----------|
| `true` | Currently only bypasses IAP — subscription saved to DB directly |
| `false` | Production mode — subscription required, real IAP flow |

**Set to `false` before releasing to production.**

> Note: `testBuild` shortcuts were removed from splash routing and post-login routing. Subscription checks now always run regardless of this flag.

Affected files:
- `lib/core/constants/constants.dart` — flag definition
- `lib/modules/subscription/controllers/subscription_controller.dart` — IAP bypass only

## Theming

### Theme System

- **Light Theme**: `AppThemeData.lightThemeData`
- **Dark Theme**: `AppThemeData.darkThemeData`
- **Theme Mode**: Managed by `ThemeManager`, persisted via `CacheManager`

### Typography

Custom fonts: Inter and PlusJakartaSans (Regular, Medium, Bold, Light, SemiBold)

## Key Dependencies

| Package | Purpose |
|---------|---------|
| `get` | State management |
| `go_router` | Declarative routing |
| `firebase_core` | Firebase initialization |
| `firebase_auth` | Authentication |
| `cloud_firestore` | Database |
| `in_app_purchase` | Subscriptions |
| `audioplayers` | Audio playback |
| `video_player` | Splash screen video playback |
| `freezed_annotation` | Immutable models |
| `flutter_screenutil` | Responsive sizing |
| `shared_preferences` | Local storage |
| `toastification` | Toast notifications |
| `flutter_svg` | SVG support |

## Assets

```
assets/
├── fonts/              # Inter and PlusJakartaSans font families
├── icons/              # SVG icons for navigation
├── images/             # App images and backgrounds
├── music/              # Audio files (.wav)
├── products/           # Product images for IAP display
└── splash_screen.mp4   # Splash screen video (plays on app launch)
```

## Android Configuration

### Package ID

`com.keychangeentertainment.cuddlebuddiesbedtime`

Set in `android/app/build.gradle.kts` as both `namespace` and `applicationId`.

### Signing

The app uses a PKCS12 keystore at `android/app/user.p12`.

Config in `android/key.properties`:
```
storeFile=user.p12
storePassword=android123
keyAlias=user
keyPassword=android123
```

SHA fingerprints (add both in Firebase Console → Project Settings → Android app):

| Type | Fingerprint |
|------|-------------|
| SHA-1 | `B3:FD:F9:30:E3:5A:01:A4:D7:84:21:F5:1C:80:3D:A0:F4:D2:E9:1B` |
| SHA-256 | `F4:6F:6D:B9:08:53:80:BD:5F:DF:C0:00:10:F1:E0:74:3E:AE:44:D8:86:6F:99:66:B5:E9:06:DA:D6:92:74:01` |

> After adding fingerprints in Firebase, re-download `google-services.json` and replace `android/app/google-services.json`.

## Build & Run

```bash
# Get dependencies
flutter pub get

# Generate code (Freezed, JSON)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Build for production
flutter build apk --release          # Android APK
flutter build appbundle --release    # Android App Bundle (Play Store)
flutter build ios                    # iOS
flutter build web                    # Web
flutter build windows                # Windows
```

## Code Generation

The project uses Freezed for immutable models. After modifying model files, run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated files:
- `*.freezed.dart` - Freezed equality/copyWith
- `*.g.dart` - JSON serialization

---

## Song Inventory

### Summary

| Category | Count | Subscription Required |
|----------|-------|----------------------|
| **Total Audio Files** | **7** | - |
| **Demo Songs** | **4** | No |
| **Full Version Songs** | **7** | Yes |
| **Exclusive (Full only)** | **3** | Yes |
| **Playlist-eligible Songs** | **5** | Yes |

---

### Audio Files in Assets (`assets/music/`)

| # | File | Used In |
|---|------|---------|
| 1 | `snow_daze.wav` | Demo, Home, Music views |
| 2 | `curiosity.wav` | Demo, Home views |
| 3 | `austin's_revenge.wav` | Demo, Home views |
| 4 | `ladybird.wav` | Demo, Home views |
| 5 | `chance_of_rain.wav` | Home view only (Full) |
| 6 | `astro's_dream.wav` | Home view only (Full) |
| 7 | `Long walk In Autumn.wav` | Home view only (Full) |

**Total: 7 unique audio files**

---

### Demo Songs (4 songs - No Subscription Required)

Accessible via `SubscriptionView` → "View Demo Songs" button → `DemoSongsView`

| # | Name | Audio File |
|---|------|------------|
| 1 | Snow Daze | `snow_daze.wav` |
| 2 | Curiosity | `curiosity.wav` |
| 3 | Austin's Revenge | `austin's_revenge.wav` |
| 4 | Ladybird | `ladybird.wav` |

**File**: `lib/modules/subscription/presentation/views/demo_songs_view.dart:27-52`

---

### Full Version Songs (6 songs - After Subscription)

Accessible via `HomeView` after subscription. The home screen shows songs in two sections:

**Browse by Mood (7 items, 6 unique songs):**

| # | Display Name | Audio File |
|---|--------------|------------|
| 1 | Summer Raining | `chance_of_rain.wav` |
| 2 | Winter Snow | `snow_daze.wav` |
| 3 | Forest Raining | `astro's_dream.wav` |
| 4 | Rainy Window | `snow_daze.wav` |
| 5 | Seaside Sunset | `curiosity.wav` |
| 6 | Morning Meadow | `ladybird.wav` |
| 7 | Peaceful Forest | `austin's_revenge.wav` |

**Recommended for You (7 items, 6 unique songs):**

| # | Display Name | Audio File |
|---|--------------|------------|
| 1 | Chance of Rain | `chance_of_rain.wav` |
| 2 | Forest Raining | `snow_daze.wav` |
| 3 | Forest Raining | `astro's_dream.wav` |
| 4 | Rainy Window | `snow_daze.wav` |
| 5 | Seaside Sunset | `curiosity.wav` |
| 6 | Morning Meadow | `ladybird.wav` |
| 7 | Peaceful Forest | `austin's_revenge.wav` |

**Today's Featured Theme:** `snow_daze.wav` (displayed as "Warm Winter Glow")

**File**: `lib/modules/home/presentation/views/home_view.dart:28-116`

---

### Music View - Playlists (After Subscription)

The Music tab (`/music`) shows:
- **Today's Featured Theme**: `snow_daze.wav`
- **User Playlists**: Users can create custom playlists from `availableSongs`
- **Available Songs for Playlists** (4 songs):

| # | Name | Audio File |
|---|------|------------|
| 1 | Snow Daze | `snow_daze.wav` |
| 2 | Curiosity | `curiosity.wav` |
| 3 | Austin's Revenge | `austin's_revenge.wav` |
| 4 | Ladybird | `ladybird.wav` |

**File**: `lib/modules/music/controllers/music_controller.dart:11-40`

---

### Song Count by View

| View | Songs Shown | Unique Songs |
|------|-------------|--------------|
| DemoSongsView | 4 | 4 |
| HomeView - Featured | 1 | 1 |
| HomeView - Browse by Mood | 7 | 6 |
| HomeView - Recommended | 7 | 6 |
| MusicView - Featured | 1 | 1 |
| MusicView - Playlists (available) | 4 | 4 |

---

## Application Flow

### 1. App Initialization Flow

```
main()
  │
  ├─> WidgetsFlutterBinding.ensureInitialized()
  │
  ├─> ThemeManager.initThemeMode()
  │   └─> Load theme preference from SharedPreferences
  │
  ├─> Firebase.initializeApp()
  │
  ├─> MusicPlayerController registered permanently (Get.put)
  │   └─> Available app-wide, including outside the dashboard shell
  │
  ├─> IAPService.instance.initialize()
  │   └─> Setup purchase stream listener
  │   └─> Check IAP availability
  │   └─> Load products (silver, gold, platinum)
  │
  └─> runApp(KeyChangeEntertainmentApp)
      └─> MaterialApp.router with GoRouter config
```

**File**: `lib/main.dart`

---

### 2. Splash Screen & Auth Check Flow

```
SplashView (initial route: /splash)
  │
  ├─> Play entrance animations (4 seconds)
  │   ├─> Text "KEY CHANGE" fades in
  │   └─> Logo container animates into view
  │
  └─> After 4 seconds:
      │
      ├─> AuthService.instance.isLoggedInAsync
      │   └─> Check FirebaseAuth.authStateChanges()
      │
      ├─> If NOT logged in:
      │   └─> context.goNamed(SignInView.name) ──> /sign-in
      │
      └─> If logged in:
          │
          ├─> testBuild == true ──> /home (skip subscription check)
          │
          └─> testBuild == false:
              ├─> Fetch UserModel from Firestore
              ├─> Has active subscription ──> /home
              └─> No subscription ──> /subscription
```

**File**: `lib/modules/splash/splash_view.dart`

---

### 3. Authentication Flow

#### 3.1 Email/Password Sign In

```
SignInView
  │
  ├─> User enters email & password
  │   └─> Optional: "Remember Me" checkbox
  │
  ├─> SignInController.signIn()
  │   │
  │   ├─> NetworkCall.networkCall()
  │   │   └─> Shows loading indicator
  │   │
  │   ├─> AuthRepository.instance.signIn()
  │   │   └─> AuthService.instance.signIn()
  │   │       └─> FirebaseAuth.signInWithEmailAndPassword()
  │   │
  │   ├─> On success:
  │   │   ├─> Cache userId in SharedPreferences
  │   │   ├─> Fetch UserModel from Firestore (null-safe: falls back to Firebase Auth profile)
  │   │   ├─> Cache username, email
  │   │   └─> Save credentials if "Remember Me" checked
  │   │
  │   └─> Navigation decision:
  │       ├─> testBuild == true ──> /home
  │       ├─> Has active subscription ──> /home (HomeView)
  │       └─> No subscription ──> /subscription (SubscriptionView)
```

**Files**: 
- `lib/modules/auth/controllers/sign_in_controller.dart:94-152`
- `lib/modules/auth/repository/auth_repository.dart:85-97`

#### 3.2 Email/Password Sign Up

```
SignUpView
  │
  ├─> Show ThemeModeModal (first time only)
  │
  ├─> User enters fullName, email, password
  │
  ├─> SignUpController.signUp()
  │   │
  │   ├─> NetworkCall.networkCall()
  │   │
  │   ├─> AuthRepository.instance.signUp()
  │   │   ├─> AuthService.instance.signUp()
  │   │   │   └─> FirebaseAuth.createUserWithEmailAndPassword()
  │   │   │
  │   │   ├─> Create UserModel in Firestore
  │   │   └─> Cache user data locally
  │   │
  │   └─> On success:
  │       └─> Go to /subscription (SubscriptionView)
```

**Files**: 
- `lib/modules/auth/controllers/sign_up_controller.dart:69-96`
- `lib/modules/auth/repository/auth_repository.dart:24-46`

#### 3.3 Google Sign-In Flow

```
User taps "Continue with Google" (Sign In or Sign Up)
  │
  ├─> AuthRepository.instance.signInWithGoogle()
  │   │
  │   ├─> AuthService.instance.signInWithGoogle()
  │   │   ├─> GoogleSignIn.initialize()
  │   │   ├─> GoogleSignIn.authenticate()
  │   │   ├─> Get GoogleSignInAuthentication
  │   │   ├─> Create OAuthCredential
  │   │   └─> FirebaseAuth.signInWithCredential()
  │   │
  │   ├─> Check if user exists in Firestore
  │   │   ├─> If new user: Create UserModel doc
  │   │   └─> If existing: Load user data
  │   │
  │   └─> Cache user data locally
  │
  └─> Navigation decision:
      ├─> Has subscription ──> /home
      └─> No subscription ──> /subscription
```

**Files**: 
- `lib/core/services/auth_service.dart:134-177`
- `lib/modules/auth/repository/auth_repository.dart:48-83`

#### 3.4 Forgot Password Flow

```
SignInView ──> ForgotPasswordView (/sign-in/forgot-password)
  │
  ├─> User enters email
  │
  └─> SignInController.forgotPassword()
      └─> AuthService.instance.sendPasswordResetEmail()
          └─> FirebaseAuth.sendPasswordResetEmail()
              └─> Success toast shown
```

**File**: `lib/modules/auth/controllers/sign_in_controller.dart:154-187`

---

### 4. Demo vs Full Version Flow

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           BEFORE SUBSCRIPTION                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  SubscriptionView                                                            │
│    │                                                                         │
│    ├─> DemoSongsWidget ──> "View Demo Songs" button                          │
│    │         │                                                               │
│    │         └─> DemoSongsView (/subscription/demo-songs)                    │
│    │               │                                                         │
│    │               └─> 4 Demo Songs (Snow Daze, Curiosity, etc.)             │
│    │                   • Limited selection                                    │
│    │                   • Marked with "Premium" badge                         │
│    │                   • Full playback available                             │
│    │                   • Music stops automatically on back press             │
│    │                                                                         │
│    └─> Plan Selection ──> Subscribe ──> /home                                │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────┐
│                            AFTER SUBSCRIPTION                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  HomeView (/home) - Full Access                                             │
│    │                                                                         │
│    ├─> Today's Featured Theme (1 song)                                       │
│    │                                                                         │
│    ├─> Browse by Mood (7 songs - 6 unique)                                   │
│    │   └─> Includes: chance_of_rain, astro's_dream (exclusive)               │
│    │                                                                         │
│    └─> Recommended for You (7 songs - 6 unique)                              │
│        └─> Full catalog access                                               │
│                                                                              │
│  MusicView (/music) - Playlist Management                                    │
│    │                                                                         │
│    ├─> Today's Featured Theme                                                │
│    │                                                                         │
│    ├─> Create custom playlists                                               │
│    │                                                                         │
│    ├─> Add songs to playlists                                                │
│    │   └─> 4 available songs to choose from                                  │
│    │                                                                         │
│    └─> Manage playlists (add/remove songs, delete)                           │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘

Song Comparison:
┌──────────────────────┬──────────────┬──────────────────┐
│ Feature              │ Demo (Free)  │ Full (Paid)      │
├──────────────────────┼──────────────┼──────────────────┤
│ Unique Songs         │ 4            │ 6                │
│ Exclusive Songs      │ 0            │ 2                │
│                      │              │ (chance_of_rain, │
│                      │              │  astro's_dream)  │
│ Playlist Songs       │ 0            │ 4                │
│ Browse by Mood       │ No (0 songs) │ Yes (7 items)    │
│ Recommendations      │ No (0 songs) │ Yes (7 items)    │
│ Playlists            │ No           │ Yes              │
│ Music Player         │ Yes          │ Yes              │
└──────────────────────┴──────────────┴──────────────────┘
```

---

### 4.1 Subscription Flow

```
SubscriptionView (after auth, if no active subscription)
  │
  ├─> SubscriptionController.onInit()
  │   ├─> Setup IAPService.onPurchaseSuccess callback
  │   └─> Load IAP products (prices from store)
  │
  ├─> User sees 3 plans:
  │   ├─> Silver ($0.99) - One-time
  │   ├─> Gold ($1.99) - Subscription
  │   └─> Platinum ($19.99) - Subscription
  │
  ├─> User selects a plan
  │
  ├─> "Start Subscription" button tapped
  │   │
  │   ├─> Test build mode (AppConstants.testBuild = true):
  │   │   └─> Skip IAP, directly go to /home
  │   │
  │   └─> Production mode:
  │       └─> IAPService.instance.buyProduct(productId)
  │           └─> Platform purchase flow
  │
  └─> On purchase success:
      ├─> Update Firestore: user.subscriptionPlan
      ├─> Show SuccessDialog
      └─> Navigate to /home
```

**Files**: 
- `lib/modules/subscription/controllers/subscription_controller.dart`
- `lib/modules/subscription/presentation/views/subscription_view.dart`

---

### 5. Dashboard & Navigation Flow

```
DashboardView (shell route wrapper)
  │
  ├─> MusicPlayerController initialized (permanent)
  │
  ├─> Body: BgWidget + NavigationShell + MiniPlayer overlay
  │
  └─> Bottom Navigation Bar (5 items):
      │
      ├─> [0] Home ──> HomeView (/home)
      │
      ├─> [1] Music ──> MusicView (/music)
      │
      ├─> [2] Shop ──> Opens ProductSheet (modal)
      │
      ├─> [3] Photos ──> PhotoView (/photo)
      │
      └─> [4] Settings ──> SettingsView (/settings)
```

**File**: `lib/modules/dashboard/presentation/views/dashboard_view.dart`

---

### 6. Music Player Flow

#### 6.1 Opening the Player

```
User taps a music item (HomeView, MusicView, etc.)
  │
  └─> context.pushNamed(MusicPlayer.name, extra: MusicPlayerModel)
      │
      ├─> MusicPlayerModel contains:
      │   ├─> musicList: List<MusicModel>
      │   └─> currentIndex: int
      │
      └─> MusicPlayer.builder()
          └─> MusicPlayerController.setPlaylist(model)
              └─> _loadMusic()
                  ├─> Determine source (asset/network)
                  ├─> player.setSource()
                  └─> player.resume()
```

#### 6.2 Player State Management

```
MusicPlayerController
  │
  ├─> State:
  │   ├─> currentMusic: MusicModel?
  │   ├─> isPlaying: bool
  │   ├─> isLooping: bool
  │   ├─> isShuffling: bool
  │   ├─> currentPosition: Duration
  │   ├─> totalDuration: Duration
  │   └─> isLoading: bool
  │
  ├─> Audio Listeners:
  │   ├─> onDurationChanged ──> Update totalDuration
  │   ├─> onPositionChanged ──> Update currentPosition
  │   ├─> onPlayerStateChanged ──> Update isPlaying
  │   └─> onPlayerComplete ──> Auto-next or loop
  │
  └─> Actions:
      ├─> toggleAudioPlayPause()
      ├─> playNext() / playPrevious()
      ├─> toggleLoop() / toggleShuffle()
      ├─> seekTo(value)
      └─> stopAndClosePlayer()
```

#### 6.3 Mini Player

```
MiniPlayer (persistent overlay on dashboard)
  │
  ├─> Hidden when no music is loaded
  │
  ├─> Shows when currentMusic != null:
  │   ├─> Album art thumbnail
  │   ├─> Track name & subtitle
  │   ├─> Progress indicator
  │   └─> Controls: prev, play/pause, next, close
  │
  └─> Tap ──> Opens full MusicPlayer view
```

**Files**: 
- `lib/modules/music_player/controllers/music_player_controller.dart`
- `lib/modules/music_player/presentation/widgets/mini_player.dart`

---

### 7. Home View Flow

```
HomeView (/home)
  │
  ├─> Load user greeting from cache
  │   └─> "Good Morning/Afternoon/Evening/Night {name}"
  │
  ├─> Load durations asynchronously (_loadDurations)
  │   ├─> For each unique audioPath in Recommendations list
  │   ├─> AudioPlayer().setSourceAsset(path) + getDuration()
  │   ├─> Dispose player immediately (no playback)
  │   └─> setState to update displayed duration (shows "--:--" until loaded)
  │
  ├─> Search functionality
  │   └─> Filters "Browse by Mood" and "Recommended" lists
  │
  ├─> Today's Featured Theme
  │   └─> Tap ──> Opens MusicPlayer with single track
  │
  ├─> Browse by Mood (horizontal list)
  │   └─> Tap ──> Opens MusicPlayer with full list
  │
  └─> Recommended for You (vertical list)
      ├─> Shows real duration per track (loaded async on init)
      └─> Tap ──> Opens MusicPlayer with full list
```

**File**: `lib/modules/home/presentation/views/home_view.dart`

---

### 8. Settings Flow

```
SettingsView (/settings)
  │
  ├─> Account Information
  │   └─> View/edit user profile
  │
  ├─> Change Password
  │   └─> AuthService.changePassword()
  │
  ├─> Appearance and Personalization
  │   └─> Theme mode switch (light/dark)
  │
  ├─> Playback and Audio
  │   └─> Audio settings
  │
  ├─> Support Center
  │   └─> Help & support
  │
  ├─> Privacy Policy
  │   └─> App privacy policy
  │
  ├─> FAQ
  │   └─> Frequently asked questions
  │
  ├─> [Test Mode only] Cancel Subscription
  │   └─> Clears subscriptionPlan/Start/EndDate from Firestore
  │       └─> Navigates to /subscription (stays logged in)
  │
  ├─> [Test Mode only] Revoke & Logout
  │   └─> Clears subscription from Firestore + clears cache + signs out
  │       └─> Navigates to /sign-in
  │
  └─> Logout
      └─> Clears cache + signs out ──> /sign-in
```

**File**: `lib/modules/settings/presentation/views/settings_view.dart`

---

### 9. Data Flow Summary

```
┌─────────────────────────────────────────────────────────────┐
│                         UI Layer                             │
│  (Views, Widgets)                                           │
│  • Renders UI based on controller state                     │
│  • User interactions trigger controller methods             │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                    Controller Layer (GetX)                   │
│  • Holds UI state                                           │
│  • Calls repository/service methods                         │
│  • Calls update() to rebuild UI                             │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                   Repository/Service Layer                   │
│  • AuthRepository → AuthService → Firebase Auth             │
│  • Database → Cloud Firestore                               │
│  • IAPService → in_app_purchase                             │
│  • CacheManager → SharedPreferences                         │
└─────────────────────────────────────────────────────────────┘
```

---

### 10. NetworkCall Utility

The `NetworkCall.networkCall()` wrapper provides consistent async operation handling:

```dart
await NetworkCall.networkCall(
  future: () async {
    // Async operation (API call, auth, etc.)
  },
  formKey: formKey,              // Optional: validate form first
  isInternetCheckEnabled: true,  // Optional: check connectivity
  onComplete: (response) {
    // Success callback
  },
  onError: (error, stackTrace) {
    // Error callback with toast
  },
);
```

**Behavior**:
1. Shows loading indicator
2. Executes the future
3. Hides loading indicator
4. Calls onComplete or onError

**File**: `lib/core/utils/network_call.dart`

---

### 11. Local Storage Keys (SharedPreferences)

| Key | Purpose |
|-----|---------|
| `userId` | Current user's Firebase UID |
| `username` | User's display name |
| `email` | User's email |
| `savedEmail` | Remembered email (if "Remember Me") |
| `savedPassword` | Remembered password (if "Remember Me") |
| `themeMode` | Theme preference (light/dark) |
| `hasShownThemeDialog` | Flag for first-time theme modal |
| `playlists` | User playlists data |
| `photos` | User photos data |

**File**: `lib/core/constants/constants.dart`