/// 병원 데이터의 전화번호를 걸 수 있는 번호로 바꾼다.
///
/// 원본(data/final.json)은 숫자로 저장되면서 맨 앞 0이 빠지고 '.0'이 붙었다.
/// 예: '27307777.0' → '02-730-7777'. 번호가 없거나 자릿수가 맞지 않으면 null.
String? formatPhone(String raw) {
  final digits = raw.trim().replaceFirst(RegExp(r'\.0+$'), '').replaceAll(RegExp(r'\D'), '');
  // 1588, 1522 같은 전국 대표번호에는 지역번호가 없다.
  if (RegExp(r'^1[5-9]\d{6}$').hasMatch(digits)) {
    return '${digits.substring(0, 4)}-${digits.substring(4)}';
  }
  final full = digits.startsWith('0') ? digits : '0$digits';
  final match = RegExp(r'^(02|0505|0\d{2})(\d{3,4})(\d{4})$').firstMatch(full);
  return match == null ? null : '${match[1]}-${match[2]}-${match[3]}';
}
