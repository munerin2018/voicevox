// =============================================================
// speech_web.dart
// 読み上げ機能の「ブラウザ実装」。
// ブラウザ標準の音声合成（Web Speech API）を dart:html 経由で使う。
// 外部サービス（VOICEVOX等）には接続しない。
// =============================================================

// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;

class SpeechService {
  // テキストを音声で読み上げる。
  //   rate  … 速さ、pitch … 高さ、lang … 言語（既定は日本語）
  void speak(String text,
      {double rate = 1.0, double pitch = 1.0, String lang = 'ja-JP'}) {
    final synth = html.window.speechSynthesis;
    if (synth == null) return; // 非対応ブラウザは何もしない

    // 前の読み上げが残っていれば止めてから話す
    synth.cancel();

    final utter = html.SpeechSynthesisUtterance(text)
      ..lang = lang
      ..rate = rate
      ..pitch = pitch;
    synth.speak(utter);
  }

  // 読み上げを止める
  void stop() {
    html.window.speechSynthesis?.cancel();
  }

  // この環境で音声合成が使えるか
  bool get isSupported => html.window.speechSynthesis != null;
}
