import 'package:flutter/material.dart';
import 'no_idea_screen.dart';
import 'specific_question_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('careerConsulting-ai'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'No Idea'),
            Tab(text: 'Specific Question'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          NoIdeaScreen(),
          SpecificQuestionScreen(),
        ],
      ),
    );
  }
}
