import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AdminFeedbackPage extends StatefulWidget {
  const AdminFeedbackPage({super.key});

  @override
  State<AdminFeedbackPage> createState() => _AdminFeedbackPageState();
}

class _AdminFeedbackPageState extends State<AdminFeedbackPage> {
  List feedbacks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchFeedbacks();
  }

  Future<void> fetchFeedbacks() async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("user_id"); // Admin user ID

    final response = await http.get(
      Uri.parse('http://10.0.2.2:8000/admin/feedbacks/$userId'),
    );

    if (response.statusCode == 200) {
      setState(() {
        feedbacks = json.decode(response.body);
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${response.statusCode}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin - All Feedbacks')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : feedbacks.isEmpty
              ? const Center(child: Text('No feedbacks yet'))
              : ListView.builder(
                  itemCount: feedbacks.length,
                  itemBuilder: (context, index) {
                    final f = feedbacks[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Show item type as typed by the user
                            Text(
                              "Item Type: ${f['item_type']}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 5),

                            // Show feedback message
                            Text(
                              "${f['message']}",
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 5),

                            // Show rating below message
                            Row(
                              children: List.generate(5, (i) {
                                return Icon(
                                  i < (f['rating'] ?? 0)
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 20,
                                );
                              }),
                            ),
                            const SizedBox(height: 5),

                            // Optional: timestamp
                            if (f['created_at'] != null)
                              Text(
                                "Created: ${f['created_at']}",
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}