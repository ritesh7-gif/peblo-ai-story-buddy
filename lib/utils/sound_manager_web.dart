import 'dart:js' as js;

Future<void> playSuccessImpl() async {
  try {
    final audioContextClass = js.context['AudioContext'] ?? js.context['webkitAudioContext'];
    if (audioContextClass == null) return;
    
    final audioCtx = js.JsObject(audioContextClass);
    final double currentTime = (audioCtx['currentTime'] as num).toDouble();
    
    void playNote(double freq, double startTime, double duration, double volume) {
      final oscObj = audioCtx.callMethod('createOscillator') as js.JsObject;
      final gainObj = audioCtx.callMethod('createGain') as js.JsObject;
      
      oscObj['type'] = 'sine';
      oscObj['frequency']['value'] = freq;
      
      final gainParam = gainObj['gain'] as js.JsObject;
      gainParam.callMethod('setValueAtTime', [volume, currentTime + startTime]);
      gainParam.callMethod('exponentialRampToValueAtTime', [0.01, currentTime + startTime + duration]);
      
      oscObj.callMethod('connect', [gainObj]);
      gainObj.callMethod('connect', [audioCtx['destination']]);
      
      oscObj.callMethod('start', [currentTime + startTime]);
      oscObj.callMethod('stop', [currentTime + startTime + duration]);
    }

    // Play E5 -> G5 -> C6 chime
    playNote(659.25, 0.0, 0.15, 0.1);
    playNote(783.99, 0.1, 0.15, 0.1);
    playNote(1046.50, 0.2, 0.3, 0.15);
  } catch (e) {
    // Fail silently
  }
}
