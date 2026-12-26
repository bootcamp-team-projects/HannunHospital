import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mytownmysymptom/config.dart';
import 'package:mytownmysymptom/db/dao/dao_custom.dart';
import 'package:mytownmysymptom/db/seed.dart';
import 'package:mytownmysymptom/service/saved_hospitals.dart';
import 'package:mytownmysymptom/util/phone.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  final source = File('data/final.json').readAsStringSync();

  test('실제 데이터를 처음 한 번만 넣고, 다시 실행해도 저장된 내용을 지우지 않음', () async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    await databaseFactory.setDatabasesPath(Directory.systemTemp.createTempSync().path);
    final db = await RDB.instance();
    expect(await seedHospitals(db, source), 4904);
    await db.update('Hospital', {'name': '내가 고친 이름'}, where: 'id = 5');
    expect(await seedHospitals(db, source), 0);
    expect((await hospitalHandler.queryK({'id': 5})).single.name, '내가 고친 이름');
    expect(await loadSavedHospitals(), hasLength(4904));
  });

  test('전화번호: 빠진 0을 되살리고 대표번호는 그대로', () {
    expect(formatPhone('27307777.0'), '02-730-7777');
    expect(formatPhone('216447541.0'), '02-1644-7541');
    expect(formatPhone('7042687246.0'), '070-4268-7246');
    expect(formatPhone('15222700.0'), '1522-2700');
    expect(formatPhone('02-730-7777'), '02-730-7777');
    expect(formatPhone('0'), isNull);
    expect(formatPhone(''), isNull);
  });

  test('전화번호: 실제 데이터에서 걸 수 없는 번호의 수', () {
    final rows = (jsonDecode(source) as List).cast<Map<String, dynamic>>();
    final missing = rows.where((r) => formatPhone(r['phone'] as String) == null);
    expect(missing.length, lessThanOrEqualTo(220));
  });
}
