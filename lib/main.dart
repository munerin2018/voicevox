// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、読み上げ画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'voice/voice_screen.dart';

void main() {
  runApp(const VoiceVoxApp());
}

class VoiceVoxApp extends StatelessWidget {
  const VoiceVoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'voiceVox（読み上げツール）',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const VoiceScreen(),
    );
  }
}
