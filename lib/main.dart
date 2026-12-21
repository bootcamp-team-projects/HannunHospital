import 'package:flutter/material.dart';
import 'package:mytownmysymptom/view/home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Never delete a local database during normal application startup.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '한눈 건강관리',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Home(),
    );
  }
}