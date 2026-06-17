import 'dart:developer' as developer;
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;
    try {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setSpeechRate(0.45); // Slower, kid-friendly speed
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.2);      // Cheerful, cute robot pitch
      _isInitialized = true;
    } catch (e) {
      developer.log("TTS Initialization Error: $e", name: 'TtsService');
      rethrow;
    }
  }

  void setHandlers({
    required void Function() onStart,
    required void Function() onComplete,
    required void Function(String error) onError,
    void Function(int start, int end, String word)? onProgress,
  }) {
    _flutterTts.setStartHandler(() {
      onStart();
    });

    _flutterTts.setCompletionHandler(() {
      onComplete();
    });

    _flutterTts.setErrorHandler((message) {
      onError(message.toString());
    });

    _flutterTts.setCancelHandler(() {
      onComplete();
    });

    if (onProgress != null) {
      _flutterTts.setProgressHandler((String text, int start, int end, String word) {
        onProgress(start, end, word);
      });
    }
  }

  Future<void> speak(String text) async {
    await init();
    try {
      var result = await _flutterTts.speak(text);
      // flutter_tts speak return value can be int or dynamic, usually 1 for success on some platforms.
      if (result == 0) {
        throw Exception("TTS Engine returned failure code (0).");
      }
    } catch (e) {
      developer.log("TTS Speak Error: $e", name: 'TtsService');
      rethrow;
    }
  }

  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (e) {
      developer.log("TTS Stop Error: $e", name: 'TtsService');
    }
  }
}
