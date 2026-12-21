import 'package:flutter/material.dart';
import 'package:mytownmysymptom/view/symptom.dart' show SymptomScreen;
import 'package:mytownmysymptom/model/hospital.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("한눈 건강관리"),
      ),
      body: Center(
        child: Column(
          children: [
            Text(Hospital.keys.join(", ")),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SymptomScreen()),
              ),
              child: const Text('증상 기록하기'),
            ),
          ],
        ),
      ),
    );
  }
}