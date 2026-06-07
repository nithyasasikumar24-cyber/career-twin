import 'package:flutter/material.dart';
import 'add_student.dart';
import 'view_students.dart';
import 'career_recommendation.dart';
import 'skill_gap.dart';

void main() {
  runApp(const CareerTwinApp());
}

class CareerTwinApp extends StatelessWidget {
  const CareerTwinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Career Twin',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildCard(
    BuildContext context,
    String title,
    IconData icon,
    Widget screen,
  ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: ListTile(
        leading: Icon(icon, size: 35),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => screen,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Career Twin"),
        centerTitle: true,
      ),
      body: ListView(
        children: [

          const SizedBox(height: 20),

          buildCard(
            context,
            "Add Student",
            Icons.person_add,
            const AddStudentScreen(),
          ),

          buildCard(
            context,
            "View Students",
            Icons.people,
            const ViewStudentsScreen(),
          ),

          buildCard(
            context,
            "Career Recommendation",
            Icons.work,
            const CareerRecommendationScreen(),
          ),

          buildCard(
          context,
          "Skill Gap Analysis",
          Icons.analytics,
          const SkillGapScreen(),
          ),

          buildCard(
            context,
            "Learning Roadmap",
            Icons.map,
            const AddStudentScreen(),
          ),

          buildCard(
            context,
            "Resume Score",
            Icons.description,
            const AddStudentScreen(),
          ),

          buildCard(
            context,
            "Upload Resume",
            Icons.upload_file,
            const AddStudentScreen(),
          ),
        ],
      ),
    );
  }
}