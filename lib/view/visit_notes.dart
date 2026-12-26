import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// In-memory notes only. Nothing is sent to the original prediction API.
class VisitNotesScreen extends StatefulWidget {
  const VisitNotesScreen({super.key});

  @override
  State<VisitNotesScreen> createState() => _VisitNotesScreenState();
}

class _VisitNotesScreenState extends State<VisitNotesScreen> {
  final _symptoms = TextEditingController();
  final _duration = TextEditingController();
  final _questions = TextEditingController();
  final _medication = TextEditingController();

  List<TextEditingController> get _fields => [_symptoms, _duration, _medication, _questions];

  @override
  void dispose() {
    for (final field in _fields) { field.dispose(); }
    super.dispose();
  }

  String _summary() {
    final labels = ['불편한 점', '시작 시점', '복용 중인 약', '상담할 질문'];
    return List.generate(labels.length, (i) => '${labels[i]}: ${_fields[i].text.trim()}')
        .where((line) => !line.endsWith(': ')).join('\n');
  }

  Future<void> _copy() async {
    final text = _summary();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('메모를 먼저 입력해 주세요.')));
      return;
    }
    try {
      await Clipboard.setData(ClipboardData(text: '진료 메모\n$text'));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('메모를 복사했습니다. 개인 정보가 포함될 수 있습니다.')));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('복사하지 못했습니다. 내용을 직접 선택해 주세요.')));
    }
  }

  Widget _field(String label, String hint, TextEditingController controller, {int lines = 2}) {
    return TextField(
      controller: controller,
      maxLines: lines,
      maxLength: 500,
      decoration: InputDecoration(labelText: label, hintText: hint, alignLabelWithHint: true, border: const OutlineInputBorder()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('진료 메모')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('상담 전에 정리해 보세요', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                const Text('진료 시 참고할 수 있는 기록입니다. 진단이나 위험도 평가를 하지 않으며, 뒤로 나가면 입력 내용은 저장되지 않습니다. 복사할 때는 개인정보에 주의해 주세요.'),
                const SizedBox(height: 24),
                _field('불편한 점', '기억하고 싶은 내용을 적어주세요', _symptoms, lines: 3),
                const SizedBox(height: 12),
                _field('시작 시점', '언제부터 불편했나요?', _duration),
                const SizedBox(height: 12),
                _field('복용 중인 약 (선택)', '상담 시 확인할 약의 정보', _medication),
                const SizedBox(height: 12),
                _field('상담할 질문', '의료진에게 물어보고 싶은 내용', _questions, lines: 3),
                const SizedBox(height: 12),
                FilledButton.icon(onPressed: _copy, icon: const Icon(Icons.copy), label: const Text('진료 메모 복사')),
                TextButton(
                  onPressed: () { for (final field in _fields) { field.clear(); } },
                  child: const Text('입력 내용 지우기'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
