// 画面が表示されることを確認する簡単なテストです。
// （読み上げ自体はブラウザ機能なので、VMテストでは画面表示のみ確認）

import 'package:flutter_test/flutter_test.dart';

import 'package:voicevox/main.dart';

void main() {
  testWidgets('再生ボタンと話者プリセットが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const VoiceVoxApp());
    await tester.pump();

    expect(find.text('再生'), findsOneWidget);
    expect(find.text('停止'), findsOneWidget);
    expect(find.text('ノーマル'), findsOneWidget);
  });
}
