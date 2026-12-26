import 'dart:convert';

import 'package:sqflite/sqflite.dart';

/// 병원 목록이 비어 있을 때만 앱에 든 데이터를 넣는다. 저장된 데이터는 지우지 않는다.
/// 도중에 실패하면 모두 되돌려, 다음 실행에서 처음부터 다시 넣는다.
Future<int> seedHospitals(Database db, String json) => db.transaction((txn) async {
  final count = Sqflite.firstIntValue(await txn.rawQuery('SELECT COUNT(*) FROM Hospital')) ?? 0;
  if (count > 0) return 0;
  const columns = [
    'name', 'emergencyRoomName', 'type', 'phone', 'city', 'district', 'address',
    'lat', 'lng', 'generalEmergencyAvailable', 'generalEmergencyTotal',
  ];
  final rows = jsonDecode(json) as List;
  final batch = txn.batch();
  for (final row in rows) {
    batch.insert('Hospital', {for (final key in columns) key: (row as Map)[key]});
  }
  await batch.commit(noResult: true);
  return rows.length;
});
