import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final degreeController = TextEditingController();
  final skillsController = TextEditingController();
  Future<void> addStudent() async {
  final response = await http.post(
    Uri.parse("http://127.0.0.1:8000/students"),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "name": nameController.text,
      "email": emailController.text,
      "degree": degreeController.text,
      "skills": skillsController.text,
    }),
  );

  if (response.statusCode == 200) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Added Successfully"),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Failed to Add Student"),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Student"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
              ),
            ),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            TextField(
              controller: degreeController,
              decoration: const InputDecoration(
                labelText: "Degree",
              ),
            ),

            TextField(
              controller: skillsController,
              decoration: const InputDecoration(
                labelText: "Skills",
              ),
            ),

            const SizedBox(height: 20),

           ElevatedButton(
              onPressed: addStudent,
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}