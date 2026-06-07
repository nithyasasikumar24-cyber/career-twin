import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CareerRecommendationScreen extends StatefulWidget {
  const CareerRecommendationScreen({super.key});

  @override
  State<CareerRecommendationScreen> createState() =>
      _CareerRecommendationScreenState();
}

class _CareerRecommendationScreenState
    extends State<CareerRecommendationScreen> {

  final studentIdController = TextEditingController();

  List careers = [];

  Future<void> getRecommendations() async {

    final response = await http.get(
      Uri.parse(
        "http://localhost:8000/career/${studentIdController.text}",
      ),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      setState(() {
        careers = data["recommended_careers"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Career Recommendation",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: studentIdController,
              decoration: const InputDecoration(
                labelText: "Enter Student ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: getRecommendations,
              child: const Text(
                "Get Recommendations",
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: careers.length,

                itemBuilder: (context, index) {

                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.work,
                      ),
                      title: Text(
                        careers[index],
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