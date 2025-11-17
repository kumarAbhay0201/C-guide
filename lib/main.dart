import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const CareerConsultingAI());
}

class CareerConsultingAI extends StatelessWidget {
  const CareerConsultingAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'careerConsulting-ai',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        fontFamily: 'Poppins',
      ),
      home: const HomePage(),
    );
  }
}
