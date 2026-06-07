import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ViewStudentsScreen extends StatefulWidget {
  const ViewStudentsScreen({super.key});

  @override
  State<ViewStudentsScreen> createState() =>
      _ViewStudentsScreenState();
}

class _ViewStudentsScreenState
    extends State<ViewStudentsScreen> {

  List students = [];

  Future<void> getStudents() async {

    final response = await http.get(
      Uri.parse("http://localhost:8000/students"),
    );

    if (response.statusCode == 200) {
      setState(() {
        students = jsonDecode(response.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getStudents();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),

        actions: [
          IconButton(
            onPressed: getStudents,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: students.isEmpty
          ? const Center(
              child: Text(
                "No Students Found",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: students.length,

              itemBuilder: (context, index) {

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 4,

                  child: Padding(
                    padding: const EdgeInsets.all(10),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          students[index]["name"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Email: ${students[index]["email"]}",
                        ),

                        Text(
                          "Degree: ${students[index]["degree"]}",
                        ),

                        Text(
                          "Skills: ${students[index]["skills"]}",
                        ),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}