import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class MyEnquiriesPage extends StatefulWidget {
  const MyEnquiriesPage({super.key});

  @override
  State<MyEnquiriesPage> createState() => _MyEnquiriesPageState();
}

class _MyEnquiriesPageState extends State<MyEnquiriesPage> {

  List enquiries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadEnquiries();
  }

  Future<void> loadEnquiries() async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("user_id");

    final response = await http.get(
      Uri.parse("http://10.0.2.2:8000/my-enquiries/$userId"),
    );

    if (response.statusCode == 200) {
      setState(() {
        enquiries = jsonDecode(response.body);
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Enquiries")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : enquiries.isEmpty
              ? const Center(child: Text("No enquiries yet"))
              : ListView.builder(
                  itemCount: enquiries.length,
                  itemBuilder: (context, index) {
                    final enquiry = enquiries[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              "Message:",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(enquiry['message'] ?? ""),

                            const SizedBox(height: 10),

                            if (enquiry['reply'] != null)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Admin Reply:",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green),
                                  ),
                                  Text(
                                    enquiry['reply'],
                                    style: TextStyle(color: Colors.green),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "Replied at: ${enquiry['replied_at'] ?? ""}",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              )
                            else
                              Text(
                                "Waiting for admin reply...",
                                style: TextStyle(color: Colors.orange),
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