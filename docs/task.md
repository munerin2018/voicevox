# タスク管理：voiceVox（読み上げツール）

## 完了
- [x] データ定義（話者プリセット）（models.dart）
- [x] 純粋ロジック（読み上げ可否・値補正・文字数）（logic.dart）
- [x] 読み上げ機能（条件付きエクスポート：web/stub）（speech_service/web/stub.dart）
- [x] 画面（入力・プリセット・スライダー・再生/停止）（voice_screen.dart）
- [x] エントリポイント（main.dart）
- [x] 自動テスト（logic_test.dart / widget_test.dart）
- [x] 起動バッチ（run.bat）
- [x] flutter analyze / test / build web 確認

## 今後の拡張候補
- [ ] 端末にある音声（voice）一覧から選択
- [ ] 読み上げ中のハイライト表示
- [ ] 音声のファイル保存（録音）
- [ ] よく使う定型文の保存
