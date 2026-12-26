import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:mytownmysymptom/db/dao/dao_custom.dart';
import 'package:mytownmysymptom/db/seed.dart';
import 'package:mytownmysymptom/view/hello.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await seedHospitals(await RDB.instance(), await rootBundle.loadString('data/final.json'));
  } catch (error) {
    // 병원 목록이 없어도 다른 기능은 쓸 수 있다. 병원 화면이 직접 안내한다.
    debugPrint('병원 데이터 준비 실패: $error');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '한눈',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Hello(),
    );
  }
}
