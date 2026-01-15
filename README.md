# ChitChat AI

A simple Android voice companion app powered by Google's Gemini AI.

## Features

- 🎤 **Press & Hold Voice Recording** - Simple one-button interface
- 🤖 **Gemini AI Integration** - Conversational AI responses
- 🔊 **Text-to-Speech** - Automatic voice playback of responses
- ✨ **Minimal UI** - Clean, beautiful gradient design with animations

## How It Works

1. **Press and hold** the microphone button to start recording
2. **Release** the button to stop recording
3. Your speech is converted to text and sent to Gemini AI
4. Gemini responds with a friendly, concise answer
5. The response is automatically spoken back to you
6. Press and hold again to continue chatting!

## Requirements

- Flutter SDK (3.0.0 or higher)
- Android device or emulator (API level 21+)
- Microphone permissions

## Installation

### Step 1: Install Flutter

If you don't have Flutter installed:

1. Download Flutter SDK from [flutter.dev](https://docs.flutter.dev/get-started/install/windows)
2. Extract to a location (e.g., `C:\flutter`)
3. Add Flutter to your PATH:
   - Search for "Environment Variables" in Windows
   - Edit PATH and add `C:\flutter\bin`
4. Verify installation: `flutter doctor`

### Step 2: Set Up Android

1. Install Android Studio
2. Install Android SDK (API 34)
3. Accept Android licenses: `flutter doctor --android-licenses`

### Step 3: Build the App

```bash
cd d:\projects\chitchatai
flutter pub get
flutter run
```

Or build an APK:

```bash
flutter build apk --release
```

The APK will be at: `build\app\outputs\flutter-apk\app-release.apk`

## Project Structure

```
chitchatai/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── screens/
│   │   └── home_screen.dart      # Main UI with voice button
│   └── services/
│       ├── gemini_service.dart   # Gemini API integration
│       └── speech_service.dart   # STT & TTS services
├── android/                      # Android configuration
└── pubspec.yaml                  # Dependencies
```

## Dependencies

- `speech_to_text`: Voice recording and transcription
- `google_generative_ai`: Gemini API client
- `flutter_tts`: Text-to-speech output
- `permission_handler`: Microphone permissions

## Configuration

The Gemini API key is configured in `lib/services/gemini_service.dart`.

**Note**: This is a prototype. In production, never hardcode API keys.

## Usage

1. Launch the app
2. Grant microphone permission when prompted
3. Press and hold the circular button
4. Speak your message
5. Release the button
6. Listen to Gemini's response
7. Repeat!

## Troubleshooting

### "Flutter not found"
- Ensure Flutter is added to your PATH
- Restart terminal/IDE after PATH changes

### "Microphone permission denied"
- Go to Android Settings > Apps > ChitChat AI > Permissions
- Enable Microphone permission

### "No speech detected"
- Ensure you're holding the button while speaking
- Check device microphone is working
- Try speaking louder or closer to mic

## License

MIT License - Feel free to use and modify!

---

Built with ❤️ using Flutter and Gemini AI
