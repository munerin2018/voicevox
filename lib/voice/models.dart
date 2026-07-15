// =============================================================
// models.dart
// 読み上げツールのデータ定義。
//   ・入力チェックや値の補正は logic.dart
//   ・画面は voice_screen.dart
//   ・実際の読み上げ（ブラウザ音声合成）は speech_service.dart
// に分けています。
//
// 【お断り】本アプリは外部の VOICEVOX サービス/API には接続しません。
// ブラウザに標準搭載された音声合成機能（Web Speech API）で読み上げます。
// =============================================================

// 話者プリセット。声の速さ(rate)と高さ(pitch)の組み合わせで個性を出す。
//   rate  … 速さ（1.0が標準。小さいほどゆっくり）
//   pitch … 高さ（1.0が標準。大きいほど高い声）
class Speaker {
  final String name;
  final double rate;
  final double pitch;
  const Speaker(this.name, this.rate, this.pitch);
}

// 用意した話者プリセット
const List<Speaker> speakers = [
  Speaker('ノーマル', 1.0, 1.0),
  Speaker('高めの声', 1.0, 1.5),
  Speaker('低めの声', 1.0, 0.6),
  Speaker('ゆっくり', 0.7, 1.0),
  Speaker('早口', 1.6, 1.1),
];
