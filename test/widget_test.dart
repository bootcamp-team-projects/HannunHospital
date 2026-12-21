import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mytownmysymptom/main.dart';

void main() {
  testWidgets('Can open symptom record and confirm only user selections', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('증상 기록하기'));
    await tester.pumpAndSettle();
    final confirm = find.widgetWithText(ElevatedButton, '선택한 증상 확인');
    expect(tester.widget<ElevatedButton>(confirm).onPressed, isNull);
    await tester.tap(find.text('고열'));
    await tester.pumpAndSettle();
    expect(tester.widget<ElevatedButton>(confirm).onPressed, isNotNull);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.textContaining('진단이나 질환 예측을 제공하지 않습니다'), findsOneWidget);
  });
}
