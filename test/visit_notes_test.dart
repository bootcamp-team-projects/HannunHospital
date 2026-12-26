import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mytownmysymptom/view/visit_notes.dart';

void main() {
  testWidgets('notes clear and empty copy stays local', (tester) async {
    // 입력칸에 초점이 있으면 목록이 그쪽으로 되돌아가므로, 한 화면에 다 들어오는 크기로 본다.
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: VisitNotesScreen()));
    await tester.enterText(find.byType(TextField).first, '상담할 내용');
    expect(find.text('상담할 내용'), findsOneWidget);
    await tester.pumpAndSettle();
    await tester.tap(find.text('입력 내용 지우기'));
    await tester.pump();
    expect(find.text('상담할 내용'), findsNothing);
    await tester.pumpAndSettle();
    await tester.tap(find.text('진료 메모 복사'));
    await tester.pump();
    expect(find.text('메모를 먼저 입력해 주세요.'), findsOneWidget);
  });
}
