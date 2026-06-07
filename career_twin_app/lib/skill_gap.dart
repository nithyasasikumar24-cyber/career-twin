import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SkillGapScreen extends StatefulWidget {
  const SkillGapScreen({super.key});

  @override
  State<SkillGapScreen> createState() => _SkillGapScreenState();
}

class _SkillGapScreenState extends State<SkillGapScreen> {

  final studentIdController = TextEditingController();
  final careerController = TextEditingController();

  List missingSkills = [];

  Future<void> getSkillGap() async {

    final response = await http.get(
      Uri.parse(
        "http://localhost:8000/skill-gap/${studentIdController.text}/${careerController.text}",
      ),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      setState(() {
        missingSkills = data["missing_skills"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Skill Gap Analysis"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: studentIdController,
              decoration: const InputDecoration(
                labelText: "Student ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: careerController,
              decoration: const InputDecoration(
                labelText: "Career Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: getSkillGap,
              child: const Text("Analyze"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: missingSkills.length,

                itemBuilder: (context, index) {

                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.warning,
                      ),
                      title: Text(
                        missingSkills[index],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}