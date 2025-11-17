import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String resultType;
  const ResultPage({super.key, required this.resultType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$resultType Result')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Result will be displayed here after API integration.',
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
