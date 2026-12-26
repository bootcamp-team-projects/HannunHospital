import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mytownmysymptom/service/stroke_api.dart';

void main() {
  Future<String> ask(String body, [int status = 200]) => requestStrokePrediction(
    const {'age': '44.0'},
    baseUrl: 'https://example.com',
    client: MockClient((request) async {
      expect(request.url.path, '/items/result');
      return http.Response(body, status);
    }),
  );

  test('결과를 진단처럼 단정하지 않음', () async {
    expect(await ask('{"result":0}'), allOf(contains('위험군 아님'), contains('진단이 아니므로')));
    expect(await ask('{"result":1}'), allOf(contains('위험군'), contains('진단이 아니므로')));
  });

  test('서버가 없거나 오류면 결과를 만들어 내지 않음', () async {
    await expectLater(requestStrokePrediction(const {}), throwsStateError);
    await expectLater(ask('{}', 500), throwsStateError);
    await expectLater(ask('{"detail":"x"}'), throwsFormatException);
  });
}
