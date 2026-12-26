import 'dart:convert';
import 'package:http/http.dart' as http;

class DiseaseApi {
  final String baseUrl;
  final http.Client? client;
  DiseaseApi(this.baseUrl, {this.client});

  /// 빌드할 때 --dart-define=DISEASE_API_URL=https://... 로 지정한다. 없으면 예측을 쓸 수 없다.
  static const configuredBaseUrl = String.fromEnvironment('DISEASE_API_URL');
  static const failureMessage = configuredBaseUrl == ''
      ? '예측 서버가 연결되지 않은 체험용 버전이에요.'
      : '예측 결과를 받지 못했어요. 잠시 뒤 다시 시도해 주세요.';

  Future<List<Map<String, dynamic>>> predictTopK({
    required List<String> symptoms,
    int topK = 3,
  }) async {
    final features = symptoms.map((s) => s.trim())
        .where((s) => s.isNotEmpty).toSet().toList();
    if (features.isEmpty || topK < 1 || topK > 10) {
      throw ArgumentError('Invalid prediction request');
    }
    final base = Uri.tryParse(baseUrl);
    if (base == null || base.host.isEmpty ||
        (base.scheme != 'https' && !(base.scheme == 'http' &&
            ['localhost', '127.0.0.1', '10.0.2.2'].contains(base.host)))) {
      throw StateError('Configure a secure API endpoint');
    }
    final url = base.replace(path: '${base.path.replaceFirst(RegExp(r"/$"), "")}/predict');
    final owned = client == null;
    final transport = client ?? http.Client();
    try {
      final response = await transport.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'symptoms': features, 'top_k': topK}),
      ).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw StateError('Prediction service unavailable');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map || decoded['top_k'] is! List) {
        throw const FormatException('Invalid prediction response');
      }
      final rows = decoded['top_k'] as List;
      if (rows.isEmpty || rows.length > topK) {
        throw const FormatException('Invalid prediction result count');
      }
      return rows.map((item) {
        if (item is! Map || item['disease'] is! String ||
            (item['disease'] as String).trim().isEmpty ||
            item['prob'] is! num) {
          throw const FormatException('Invalid prediction item');
        }
        final score = item['prob'] as num;
        if (!score.isFinite || score < 0 || score > 1) {
          throw const FormatException('Invalid prediction score');
        }
        // 화면이 함께 보여 주는 설명(description)과 주의(precautions)도 그대로 전달한다.
        return <String, dynamic>{...item.cast<String, dynamic>(), 'prob': score};
      }).toList();
    } finally {
      if (owned) transport.close();
    }
  }
}
