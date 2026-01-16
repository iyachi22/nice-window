# Nice Window

A minimal Flutter application designed for admin access with Google Play Store compliance.

## Features

- **Splash Screen**: Professional loading screen with app branding
- **Admin Authentication**: Secure access key-based authentication
- **Clean UI**: Material Design 3 with consistent styling
- **Navigation**: Bottom navigation with Home, About Us, and Settings
- **Google Play Ready**: Configured for Google Play Store submission

## Getting Started

### Prerequisites

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio or VS Code with Flutter extensions

### Installation

1. Clone or download the project
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### Admin Access

Use the access key: `ADMIN_ACCESS_2024`

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/                  # All screen widgets
├── widgets/                  # Reusable UI components
├── services/                 # Business logic and services
├── models/                   # Data models
└── utils/                    # Constants and utilities
```

## Building for Release

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle (for Google Play Store)
```bash
flutter build appbundle --release
```

## Google Play Store Submission

The app is configured with:
- Proper app icons in all required sizes
- Android manifest with appropriate permissions
- Target SDK version for current Google Play requirements
- Professional app metadata and branding

## License

This project is created for demonstration purposes.