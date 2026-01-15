import 'package:flutter/material.dart';
import '../services/gemini_service.dart';
import '../services/speech_service.dart';

enum AppState { idle, recording, processing, speaking }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final GeminiService _geminiService = GeminiService();
  final SpeechService _speechService = SpeechService();
  
  AppState _currentState = AppState.idle;
  String _statusText = 'Press & Hold to Talk';
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    final initialized = await _speechService.initialize();
    if (!initialized) {
      setState(() {
        _statusText = 'Microphone permission required';
      });
    }
  }

  void _onPressStart() async {
    if (_currentState != AppState.idle) return;

    setState(() {
      _currentState = AppState.recording;
      _statusText = 'Listening...';
    });

    await _speechService.startListening(
      onResult: (text) => _handleTranscription(text),
      onComplete: () {},
    );
  }

  void _onPressEnd() async {
    if (_currentState != AppState.recording) return;

    await _speechService.stopListening();
    
    // If still in recording state after stopping, no speech was detected
    if (_currentState == AppState.recording) {
      setState(() {
        _currentState = AppState.idle;
        _statusText = 'No speech detected. Try again.';
      });
      
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _statusText = 'Press & Hold to Talk';
          });
        }
      });
    }
  }

  Future<void> _handleTranscription(String text) async {
    if (text.isEmpty) {
      setState(() {
        _currentState = AppState.idle;
        _statusText = 'Press & Hold to Talk';
      });
      return;
    }

    setState(() {
      _currentState = AppState.processing;
      _statusText = 'Thinking...';
    });

    try {
      final response = await _geminiService.sendMessage(text);
      
      setState(() {
        _currentState = AppState.speaking;
        _statusText = 'Speaking...';
      });

      await _speechService.speak(
        response,
        onComplete: () {
          if (mounted) {
            setState(() {
              _currentState = AppState.idle;
              _statusText = 'Press & Hold to Talk';
            });
          }
        },
      );
    } catch (e) {
      setState(() {
        _currentState = AppState.idle;
        _statusText = 'Error occurred. Try again.';
      });
      
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _statusText = 'Press & Hold to Talk';
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _speechService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6B5CE7),
              Color(0xFF8B7FE8),
              Color(0xFFAB9FE9),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                
                // Main Button
                GestureDetector(
                  onTapDown: (_) => _onPressStart(),
                  onTapUp: (_) => _onPressEnd(),
                  onTapCancel: () => _onPressEnd(),
                  child: AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: _currentState == AppState.recording
                                ? [
                                    Colors.red.withOpacity(0.8),
                                    Colors.redAccent.withOpacity(0.6),
                                  ]
                                : [
                                    Colors.white.withOpacity(0.9),
                                    Colors.white.withOpacity(0.7),
                                  ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _currentState == AppState.recording
                                  ? Colors.red.withOpacity(_pulseController.value * 0.5)
                                  : Colors.white.withOpacity(0.3),
                              blurRadius: _currentState == AppState.recording
                                  ? 20 + (_pulseController.value * 20)
                                  : 20,
                              spreadRadius: _currentState == AppState.recording
                                  ? 5 + (_pulseController.value * 10)
                                  : 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          _getIconForState(),
                          size: 80,
                          color: _currentState == AppState.recording
                              ? Colors.white
                              : const Color(0xFF6B5CE7),
                        ),
                      );
                    },
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Status Text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    _statusText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          offset: Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // App Title
                const Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: Text(
                    'ChitChat AI',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getIconForState() {
    switch (_currentState) {
      case AppState.idle:
        return Icons.mic;
      case AppState.recording:
        return Icons.mic;
      case AppState.processing:
        return Icons.hourglass_empty;
      case AppState.speaking:
        return Icons.volume_up;
    }
  }
}
