import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mytownmysymptom/service/disease_api.dart';

void main() {
  test('valid response and deduplicated inputs', () async {
    final client = MockClient((request) async {
      expect(request.body, '{"symptoms":["cough"],"top_k":3}');
      return http.Response('{"top_k":[{"disease":"example","prob":0.4}]}', 200);
    });
    final api = DiseaseApi('https://example.com', client: client);
    final result = await api.predictTopK(symptoms: ['cough',' cough ']);
    expect(result.single['prob'], 0.4);
  });
  test('rejects invalid score', () async {
    final api = DiseaseApi('https://example.com', client: MockClient((_) async =>
      http.Response('{"top_k":[{"disease":"example","prob":2}]}', 200)));
    await expectLater(api.predictTopK(symptoms: ['cough']), throwsFormatException);
  });
  test('rejects unconfigured and insecure remote API', () async {
    await expectLater(DiseaseApi('').predictTopK(symptoms: ['cough']), throwsStateError);
    await expectLater(DiseaseApi('http://example.com').predictTopK(symptoms: ['cough']), throwsStateError);
  });
}
