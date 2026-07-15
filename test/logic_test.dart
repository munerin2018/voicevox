// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:voicevox/voice/logic.dart';

void main() {
  group('読み上げ可否', () {
    test('文字があれば true', () {
      expect(canSpeak('こんにちは'), isTrue);
    });
    test('空白だけ・空文字は false', () {
      expect(canSpeak('   '), isFalse);
      expect(canSpeak(''), isFalse);
    });
  });

  group('値の補正', () {
    test('速さは0.5〜2.0に収まる', () {
      expect(clampRate(0.1), 0.5);
      expect(clampRate(3.0), 2.0);
      expect(clampRate(1.2), 1.2);
    });
    test('高さは0.0〜2.0に収まる', () {
      expect(clampPitch(-1.0), 0.0);
      expect(clampPitch(5.0), 2.0);
      expect(clampPitch(1.0), 1.0);
    });
  });

  group('文字数', () {
    test('前後の空白を除いて数える', () {
      expect(charCount('  abc  '), 3);
      expect(charCount('あいう'), 3);
    });
  });
}
