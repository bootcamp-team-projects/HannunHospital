import 'package:flutter/material.dart';
import 'package:mytownmysymptom/view/symptom.dart' show SymptomScreen;
void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '한눈 건강 기록',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color(0xFF4B64C6)),
      ),
      home: const SymptomScreen(),
    );
  }
}