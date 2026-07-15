// =============================================================
// voice_screen.dart
// 読み上げツール本体（画面・入力・再生操作）。
//   ・テキストを入力
//   ・話者プリセットを選ぶ（速さ・高さが変わる）
//   ・速さ／高さを微調整
//   ・「再生」で読み上げ、「停止」で止める
// 計算は logic.dart、実際の読み上げは speech_service.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';
import 'speech_service.dart';

class VoiceScreen extends StatefulWidget {
  const VoiceScreen({super.key});

  @override
  State<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends State<VoiceScreen> {
  final SpeechService _speech = SpeechService();
  final TextEditingController _textCtrl =
      TextEditingController(text: 'こんにちは。これはブラウザの音声合成による読み上げです。');

  Speaker _speaker = speakers.first;
  double _rate = 1.0; // 速さ
  double _pitch = 1.0; // 高さ

  @override
  void dispose() {
    _speech.stop();
    _textCtrl.dispose();
    super.dispose();
  }

  // 話者プリセットを選ぶと、速さ・高さもそのプリセット値に合わせる
  void _selectSpeaker(Speaker s) {
    setState(() {
      _speaker = s;
      _rate = clampRate(s.rate);
      _pitch = clampPitch(s.pitch);
    });
  }

  // 読み上げ開始（テキストが空なら何もしない）
  void _speak() {
    final text = _textCtrl.text;
    if (!canSpeak(text)) return;
    _speech.speak(text, rate: clampRate(_rate), pitch: clampPitch(_pitch));
  }

  void _stop() => _speech.stop();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('voiceVox（読み上げツール）')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNotice(),
            const SizedBox(height: 12),
            _buildTextField(),
            const SizedBox(height: 8),
            Text('文字数：${charCount(_textCtrl.text)}',
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            const Text('話者プリセット',
                style: TextStyle(fontWeight: FontWeight.bold)),
            _buildSpeakerChips(),
            const SizedBox(height: 16),
            _buildSlider('速さ', _rate, 0.5, 2.0,
                (v) => setState(() => _rate = v)),
            _buildSlider('高さ', _pitch, 0.0, 2.0,
                (v) => setState(() => _pitch = v)),
            const SizedBox(height: 20),
            _buildButtons(),
          ],
        ),
      ),
    );
  }

  // 外部APIを使わない旨のお断り
  Widget _buildNotice() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.amber),
      ),
      child: const Text(
        '※ 外部の VOICEVOX サービスには接続しません。'
        'ブラウザ標準の音声合成（Web Speech API）で読み上げます。\n'
        '声の種類は端末・ブラウザによって異なります。',
        style: TextStyle(fontSize: 12),
      ),
    );
  }

  Widget _buildTextField() {
    return TextField(
      controller: _textCtrl,
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: '読み上げるテキスト',
        border: OutlineInputBorder(),
      ),
      onChanged: (_) => setState(() {}), // 文字数表示を更新
    );
  }

  Widget _buildSpeakerChips() {
    return Wrap(
      spacing: 8,
      children: speakers.map((s) {
        final selected = s.name == _speaker.name;
        return ChoiceChip(
          label: Text(s.name),
          selected: selected,
          onSelected: (_) => _selectSpeaker(s),
        );
      }).toList(),
    );
  }

  Widget _buildSlider(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Row(
      children: [
        SizedBox(width: 48, child: Text(label)),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) * 10).round(),
            label: value.toStringAsFixed(1),
            onChanged: onChanged,
          ),
        ),
        SizedBox(width: 40, child: Text(value.toStringAsFixed(1))),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: _speak,
          icon: const Icon(Icons.play_arrow),
          label: const Text('再生'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          ),
        ),
        const SizedBox(width: 16),
        OutlinedButton.icon(
          onPressed: _stop,
          icon: const Icon(Icons.stop),
          label: const Text('停止'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          ),
        ),
      ],
    );
  }
}
