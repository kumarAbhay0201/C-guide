import 'package:flutter/material.dart';
import 'result_page.dart';

class SpecificQuestionScreen extends StatefulWidget {
  const SpecificQuestionScreen({super.key});

  @override
  State<SpecificQuestionScreen> createState() => _SpecificQuestionScreenState();
}

class _SpecificQuestionScreenState extends State<SpecificQuestionScreen> {
  final TextEditingController question = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            'Ask any career or personal development related question:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: question,
            decoration: const InputDecoration(
              hintText: 'Type your question...',
              border: OutlineInputBorder(),
            ),
            maxLines: 4,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (question.text.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ResultPage(resultType: 'Specific Question'),
                  ),
                );
              }
            },
            child: const Text('Generate'),
          ),
        ],
      ),
    );
  }
}
