# Firebase Setup Instructions

This project uses Firebase for backend services. The Firebase configuration files are **not included** in the repository for security reasons.

## Required Files

You need to create the following files locally:

### 1. `android/app/google-services.json`
- Download this from your Firebase Console
- Go to Project Settings → Your Apps → Android App
- Click "Download google-services.json"
- Place it in `android/app/` directory

### 2. `lib/firebase_options.dart`
- Generate this using FlutterFire CLI:
  ```bash
  # Install FlutterFire CLI
  dart pub global activate flutterfire_cli
  
  # Configure Firebase for your project
  flutterfire configure
  ```
- This will automatically create `lib/firebase_options.dart`

### 3. `ios/Runner/GoogleService-Info.plist` (if building for iOS)
- Download this from your Firebase Console
- Go to Project Settings → Your Apps → iOS App
- Click "Download GoogleService-Info.plist"
- Place it in `ios/Runner/` directory

### 4. `firebase.json` (optional, for Firebase Hosting)
- This is generated when you initialize Firebase Hosting
- Run: `firebase init hosting`

## Template Files

Template files are provided for reference:
- `android/app/google-services.json.example`
- `lib/firebase_options.dart.example`

**DO NOT** commit the actual configuration files to the repository!

## Quick Setup

1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Login to Firebase:
   ```bash
   firebase login
   ```

3. Configure your project:
   ```bash
   flutterfire configure
   ```

4. Follow the prompts to select your Firebase project and platforms

5. The necessary configuration files will be generated automatically

## Security Note

⚠️ **IMPORTANT**: Never commit these files to version control:
- `google-services.json`
- `GoogleService-Info.plist`
- `firebase_options.dart`
- `firebase.json`

These files contain sensitive API keys and project identifiers.
