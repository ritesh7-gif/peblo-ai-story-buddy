import 'package:flutter/services.dart';

Future<void> playSuccessImpl() async {
  try {
    await SystemSound.play(SystemSoundType.click);
  } catch (_) {
    // Graceful fallback if platform sounds are unavailable
  }
}
