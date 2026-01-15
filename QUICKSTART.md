# ChitChat AI - Quick Start 🚀

## If You Have Flutter Installed

```powershell
cd d:\projects\chitchatai
flutter pub get
flutter run
```

Done! The app will launch on your connected device/emulator.

---

## If You DON'T Have Flutter Installed

### Option 1: Install Flutter Now (Recommended)

Follow the detailed guide in **SETUP_GUIDE.md**

**Quick Summary:**
1. Download Flutter SDK: https://docs.flutter.dev/get-started/install/windows
2. Extract to `C:\flutter`
3. Add `C:\flutter\bin` to your PATH
4. Install Android Studio
5. Run: `flutter doctor --android-licenses`
6. Then: `flutter pub get && flutter run`

---

### Option 2: Get Help Installing

Flutter installation can be tricky the first time. Here's what you need:

**Requirements:**
- ✅ Flutter SDK
- ✅ Android Studio
- ✅ Android SDK (API 34)
- ✅ Android device or emulator

**Time needed:** ~30-45 minutes for first-time setup

See **SETUP_GUIDE.md** for step-by-step instructions with troubleshooting.

---

## Just Want to See It Work?

If you have an Android phone:

1. Ask someone with Flutter installed to run:
   ```powershell
   flutter build apk --release
   ```

2. Get the APK from:
   ```
   build\app\outputs\flutter-apk\app-release.apk
   ```

3. Transfer to your phone and install

4. Grant microphone permission when prompted

5. Press and hold the button to talk!

---

## What the App Does

1. **Press & hold** the button → speaks
2. **Release** → Gemini AI responds
3. **Listen** → response is spoken back
4. **Repeat!**

No login, no setup, just talk!

---

## Need Help?

- 📖 **Full Installation Guide**: See SETUP_GUIDE.md
- 📱 **App Documentation**: See README.md
- 🎯 **Project Details**: See walkthrough.md

---

**Ready to build?** Run these commands:

```powershell
cd d:\projects\chitchatai
flutter pub get
flutter run
```

🎉 Enjoy your AI companion!
