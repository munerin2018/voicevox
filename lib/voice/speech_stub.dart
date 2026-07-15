// =============================================================
// speech_stub.dart
// 読み上げ機能の「ダミー実装」。
// ブラウザ以外（VMテストなど）で使われ、実際には何もしない。
// speech_web.dart と同じ形（メソッド名）を持つことが大切。
// =============================================================

class SpeechService {
  // 読み上げ（ダミー：何もしない）
  void speak(String text,
      {double rate = 1.0, double pitch = 1.0, String lang = 'ja-JP'}) {}

  // 停止（ダミー：何もしない）
  void stop() {}

  // 読み上げ機能が使えるか（ダミーは常に false）
  bool get isSupported => false;
}
