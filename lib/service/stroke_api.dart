import 'dart:convert';

import 'package:http/http.dart' as http;

/// 빌드할 때 --dart-define=STROKE_API_URL=https://... 로 지정한다. (fastapi/ 폴더의 서버)
const strokeApiUrl = String.fromEnvironment('STROKE_API_URL');

/// 학습용 모델의 분류 결과를 문장으로 돌려준다. 안전하다거나 위험하다고 단정하지 않는다.
Future<String> requestStrokePrediction(
  Map<String, String> input, {
  String baseUrl = strokeApiUrl,
  http.Client? client,
}) async {
  if (baseUrl.isEmpty) throw StateError('STROKE_API_URL is not set');
  final transport = client ?? http.Client();
  try {
    final response = await transport
        .post(
          Uri.parse('$baseUrl/items/result'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(input),
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw StateError('HTTP ${response.statusCode}');
    final result = (jsonDecode(response.body) as Map)['result'];
    if (result != 0 && result != 1) throw const FormatException('Unexpected result');
    return '학습용 모델의 분류 결과: ${result == 1 ? '위험군' : '위험군 아님'}\n진단이 아니므로 걱정되는 증상이 있으면 진료를 받아 주세요.';
  } finally {
    if (client == null) transport.close();
  }
}
