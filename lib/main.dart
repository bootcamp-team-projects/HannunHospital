import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:mytownmysymptom/db/dao/dao_object.dart';
import 'package:mytownmysymptom/view/hello.dart';
import 'package:sqflite/sqflite.dart';

/// Seed the bundled directory only on an empty database, atomically.
/// Never delete a previously installed database at startup.
Future<void> initializeLocalDbOnStart() async {
  final db = await RDBObj.instance();
  final existing = Sqflite.firstIntValue(
    await db.rawQuery('SELECT COUNT(*) FROM Hospital'),
  ) ?? 0;
  if (existing > 0) return;
  final data = jsonDecode(await rootBundle.loadString('data/final.json'));
  if (data is! List || data.isEmpty) {
    throw const FormatException('Hospital directory is empty or invalid');
  }
  await db.transaction((txn) async {
    final count = Sqflite.firstIntValue(
      await txn.rawQuery('SELECT COUNT(*) FROM Hospital'),
    ) ?? 0;
    if (count > 0) return;
    final batch = txn.batch();
    const columns = [
      'name', 'phone', 'type', 'city', 'district', 'address',
      'generalEmergencyAvailable', 'generalEmergencyTotal', 'lat', 'lng',
    ];
    for (final item in data) {
      if (item is! Map || item['name'] is! String ||
          (item['name'] as String).trim().isEmpty) {
        throw const FormatException('Invalid hospital record');
      }
      batch.insert('Hospital', {
        for (final key in columns) key: item[key],
      });
    }
    await batch.commit(noResult: true);
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var directoryReady = true;
  try {
    await initializeLocalDbOnStart();
  } catch (_) {
    // No raw database errors or records are logged.
    directoryReady = false;
  }
  runApp(MyApp(directoryReady: directoryReady));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.directoryReady = true});
  final bool directoryReady;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Town, My Symptom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: directoryReady ? const Hello() : const _DirectoryUnavailable(),
    );
  }
}

class _DirectoryUnavailable extends StatelessWidget {
  const _DirectoryUnavailable();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('앱 초기화')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('병원 데이터 초기화에 실패했습니다. 앱을 다시 시작해 주세요.'),
    )),
  );
}
