# ChitChat AI - APK Build Instructions

## Prerequisites Check

Run this command to check if Flutter is installed:
```powershell
flutter --version
```

If Flutter is NOT installed, see SETUP_GUIDE.md for installation instructions.

## Build APK - Step by Step

### Step 1: Navigate to Project
```powershell
cd d:\projects\chitchatai
```

### Step 2: Install Dependencies
```powershell
flutter pub get
```

This will download all required packages:
- speech_to_text
- google_generative_ai
- flutter_tts
- permission_handler

### Step 3: Check Flutter Setup (Optional)
```powershell
flutter doctor
```

You need at least:
- ✓ Flutter
- ✓ Android toolchain

### Step 4: Build Debug APK (Quick Test)
```powershell
flutter build apk --debug
```

**Output location:**
`d:\projects\chitchatai\build\app\outputs\flutter-apk\app-debug.apk`

**Size:** ~40-50 MB
**Use for:** Testing on your device

### Step 5: Build Release APK (Production)
```powershell
flutter build apk --release
```

**Output location:**
`d:\projects\chitchatai\build\app\outputs\flutter-apk\app-release.apk`

**Size:** ~15-20 MB (smaller, optimized)
**Use for:** Distribution, actual use

## Install APK on Android Device

### Method 1: USB Cable
1. Connect Android phone to computer via USB
2. Enable USB debugging on phone (Settings → Developer Options)
3. Run:
   ```powershell
   flutter install
   ```

### Method 2: File Transfer
1. Find the APK file:
   ```powershell
   cd d:\projects\chitchatai\build\app\outputs\flutter-apk
   explorer .
   ```
2. Copy `app-release.apk` to your phone
3. Open the APK file on your phone
4. Allow installation from unknown sources if prompted
5. Install and run!

## Troubleshooting

### "Flutter not found"
- Install Flutter SDK first (see main instructions)
- Restart PowerShell after adding to PATH

### "No Android SDK"
- Install Android Studio
- Run: `flutter doctor --android-licenses`

### Build fails
```powershell
# Clean and rebuild
flutter clean
flutter pub get
flutter build apk --release
```

### Can't install on phone
- Enable "Install from Unknown Sources" in phone settings
- Check if Android version is 5.0+ (API 21+)

## Build Commands Summary

```powershell
# Install dependencies
flutter pub get

# Build debug APK (for testing)
flutter build apk --debug

# Build release APK (for distribution)
flutter build apk --release

# Run on connected device
flutter run

# Clean build files
flutter clean

# Check setup
flutter doctor
```

## After Building

Your APK will be at:
```
d:\projects\chitchatai\build\app\outputs\flutter-apk\app-release.apk
```

File size: ~15-20 MB (release) or ~40-50 MB (debug)

Transfer this file to any Android device to install ChitChat AI!

## Quick Commands

```powershell
# Complete build process
cd d:\projects\chitchatai
flutter pub get
flutter build apk --release

# Open output folder
cd build\app\outputs\flutter-apk
explorer .
```

Done! Your APK is ready to install on Android devices! 🚀
