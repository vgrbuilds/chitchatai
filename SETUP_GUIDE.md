# ChitChat AI - Setup & Installation Guide

## Quick Start (If Flutter is Already Installed)

If you already have Flutter installed and configured:

```powershell
cd d:\projects\chitchatai
flutter pub get
flutter run
```

---

## Complete Setup (Flutter Not Installed)

Follow these steps if you don't have Flutter installed yet:

### Step 1: Install Flutter SDK

1. **Download Flutter**
   - Visit: https://docs.flutter.dev/get-started/install/windows
   - Download the latest stable release (ZIP file)

2. **Extract Flutter**
   - Extract the ZIP to `C:\flutter` (or your preferred location)
   - Do NOT extract to `C:\Program Files\` (permissions issues)

3. **Add Flutter to PATH**
   - Search for "Environment Variables" in Windows Start menu
   - Click "Environment Variables" button
   - Under "User variables", find and edit "Path"
   - Click "New" and add: `C:\flutter\bin`
   - Click OK to save

4. **Verify Installation**
   ```powershell
   # Open a NEW PowerShell window
   flutter --version
   ```

### Step 2: Install Android Studio & SDK

1. **Download Android Studio**
   - Visit: https://developer.android.com/studio
   - Download and install Android Studio

2. **Install Android SDK**
   - Open Android Studio
   - Go to: Settings > Languages & Frameworks > Android SDK
   - Install SDK Platform 34 (Android 14.0)
   - Install SDK Tools:
     - Android SDK Build-Tools
     - Android SDK Command-line Tools
     - Android SDK Platform-Tools

3. **Accept Android Licenses**
   ```powershell
   flutter doctor --android-licenses
   # Press 'y' to accept all licenses
   ```

### Step 3: Verify Flutter Setup

```powershell
flutter doctor
```

You should see:
- ✓ Flutter (version X.X.X)
- ✓ Android toolchain
- ✓ Android Studio

### Step 4: Install Dependencies

```powershell
cd d:\projects\chitchatai
flutter pub get
```

This will install:
- speech_to_text
- google_generative_ai
- flutter_tts
- permission_handler

---

## Running the App

### Option 1: Run on Android Emulator

1. **Create an Emulator** (if you don't have one)
   - Open Android Studio
   - Go to: Tools > Device Manager
   - Click "Create Device"
   - Select any phone (e.g., Pixel 5)
   - Download and select Android 14.0 (API 34)
   - Finish setup

2. **Start the Emulator**
   - Open Device Manager in Android Studio
   - Click the play button next to your emulator

3. **Run the App**
   ```powershell
   cd d:\projects\chitchatai
   flutter run
   ```

### Option 2: Run on Physical Android Device

1. **Enable Developer Mode on Phone**
   - Go to Settings > About Phone
   - Tap "Build Number" 7 times
   - Developer Options will be enabled

2. **Enable USB Debugging**
   - Go to Settings > Developer Options
   - Enable "USB Debugging"

3. **Connect Phone to Computer**
   - Use USB cable
   - On phone, tap "Allow" when prompted

4. **Verify Connection**
   ```powershell
   flutter devices
   # Should show your connected device
   ```

5. **Run the App**
   ```powershell
   cd d:\projects\chitchatai
   flutter run
   ```

### Option 3: Build APK for Installation

Build a release APK that can be installed on any Android device:

```powershell
cd d:\projects\chitchatai
flutter build apk --release
```

The APK will be created at:
```
d:\projects\chitchatai\build\app\outputs\flutter-apk\app-release.apk
```

**To Install:**
- Transfer the APK to your Android device
- Open the APK file on your device
- Allow installation from unknown sources if prompted
- Install and run!

---

## Troubleshooting

### "Flutter command not found"

**Solution:**
- Restart your terminal/PowerShell after adding Flutter to PATH
- Verify PATH was added correctly: `echo $env:PATH`
- Try opening a new PowerShell window

### "No devices available"

**Solution:**
- For emulator: Make sure Android Studio emulator is running
- For physical device: Enable USB debugging and check connection
- Run: `flutter doctor` to diagnose issues

### "Build failed: SDK not found"

**Solution:**
- Open Android Studio
- Go to Settings > Android SDK
- Install Android SDK 34
- Run: `flutter doctor --android-licenses`

### "Permission denied" errors

**Solution:**
- Don't install Flutter in `C:\Program Files`
- Use `C:\flutter` instead
- Make sure you have write permissions

### App crashes on launch

**Solution:**
- Check microphone permission is granted
- Ensure device has Android 5.0+ (API 21+)
- Check logcat for errors: `flutter logs`

### "Microphone not working"

**Solution:**
- Grant microphone permission when app launches
- If denied, go to Settings > Apps > ChitChat AI > Permissions
- Enable Microphone permission

### Gemini API errors

**Solution:**
- Check internet connection
- API key is already configured in the code
- If you see quota errors, the API key may have reached its limit

---

## Development Commands

```powershell
# Get dependencies
flutter pub get

# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Build APK (debug)
flutter build apk --debug

# Build APK (release)
flutter build apk --release

# Clean build files
flutter clean

# Check for issues
flutter doctor

# View logs
flutter logs
```

---

## Project Structure

```
chitchatai/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── screens/
│   │   └── home_screen.dart         # Main UI screen
│   └── services/
│       ├── gemini_service.dart      # Gemini API client
│       └── speech_service.dart      # STT & TTS
├── android/
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml  # Permissions
│   │   │   └── kotlin/              # MainActivity
│   │   └── build.gradle             # Android config
│   ├── build.gradle
│   └── settings.gradle
├── pubspec.yaml                     # Dependencies
├── README.md                        # Documentation
└── .gitignore
```

---

## Next Steps

1. ✅ Install Flutter SDK
2. ✅ Install Android Studio & SDK
3. ✅ Run `flutter pub get`
4. ✅ Start emulator or connect device
5. ✅ Run `flutter run`
6. 🎉 Enjoy your voice companion!

---

## Need Help?

If you encounter any issues:

1. Run `flutter doctor` to check your setup
2. Check the Troubleshooting section above
3. Ensure all dependencies are installed: `flutter pub get`
4. Clean and rebuild: `flutter clean && flutter pub get`

---

Built with Flutter ❤️
