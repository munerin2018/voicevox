// =============================================================
// logic.dart
// 読み上げツールの計算部分（純粋なロジック）。
//   ・読み上げ可能なテキストか（空でないか）
//   ・速さ・高さを安全な範囲に補正する
//   ・文字数のカウント
// Flutter にも dart:html にも依存しないので、VM 上のテストで検証できます。
// =============================================================

// 読み上げできるテキストか（空白を除いて1文字以上あるか）。
bool canSpeak(String text) => text.trim().isNotEmpty;

// 速さを安全な範囲（0.5〜2.0）に収める。
double clampRate(double rate) => rate.clamp(0.5, 2.0);

// 高さを安全な範囲（0.0〜2.0）に収める。
double clampPitch(double pitch) => pitch.clamp(0.0, 2.0);

// 読み上げ対象の文字数（前後の空白を除く）。
int charCount(String text) => text.trim().length;
