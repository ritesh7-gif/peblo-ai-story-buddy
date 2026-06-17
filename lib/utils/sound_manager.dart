import 'sound_manager_stub.dart'
    if (dart.library.html) 'sound_manager_web.dart' as impl;

class SoundManager {
  static Future<void> playSuccess() async {
    await impl.playSuccessImpl();
  }
}
