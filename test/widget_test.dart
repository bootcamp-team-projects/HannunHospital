import 'package:flutter_test/flutter_test.dart';
import 'package:mytownmysymptom/main.dart';

void main() {
  testWidgets('첫 화면에 기존 메뉴가 모두 보임', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('어디가 아프세요?'), findsOneWidget);
    for (final label in ['뇌졸중 예측', '병원 찾기', '병원 지도', '병원전화', '진료 메모']) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
  });
}
