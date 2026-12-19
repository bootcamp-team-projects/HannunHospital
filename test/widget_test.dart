import 'package:flutter_test/flutter_test.dart';
import 'package:mytownmysymptom/main.dart';

void main() {
  testWidgets('Initialization failure is presented safely', (tester) async {
    await tester.pumpWidget(const MyApp(directoryReady: false));
    expect(find.text('앱 초기화'), findsOneWidget);
    expect(find.text('병원 데이터 초기화에 실패했습니다. 앱을 다시 시작해 주세요.'), findsOneWidget);
  });
}
