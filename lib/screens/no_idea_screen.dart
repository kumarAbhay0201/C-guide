import 'package:flutter/material.dart';
import 'result_page.dart';

class NoIdeaScreen extends StatefulWidget {
  const NoIdeaScreen({super.key});

  @override
  State<NoIdeaScreen> createState() => _NoIdeaScreenState();
}

class _NoIdeaScreenState extends State<NoIdeaScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController education = TextEditingController();
  final TextEditingController skills = TextEditingController();
  final TextEditingController hobbies = TextEditingController();
  final TextEditingController interests = TextEditingController();
  final TextEditingController views = TextEditingController();
  final TextEditingController events = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Fill the form to get personalized career guidance:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              _buildTextField(education, 'Education'),
              _buildTextField(skills, 'Skills'),
              _buildTextField(hobbies, 'Hobbies'),
              _buildTextField(interests, 'Interests'),
              _buildTextField(views, 'Your Views / Goals'),
              _buildTextField(events, 'Relevant Events / Achievements'),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ResultPage(
                            resultType: 'No Idea',
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text('Generate'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) =>
            value!.isEmpty ? 'Please enter your $label' : null,
      ),
    );
  }
}
