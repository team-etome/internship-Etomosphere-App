import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'adminfeedback.dart';
import 'adminenquiries.dart'; // Create this page similar to AdminEnquiriesPage

class AdminPanelPage extends StatefulWidget {
  const AdminPanelPage({super.key});

  @override
  State<AdminPanelPage> createState() => _AdminPanelPageState();
}

class _AdminPanelPageState extends State<AdminPanelPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Admin Panel",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                String? userId = prefs.getString("user_id") ?? '0';
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminEnquiriesOnlyPage(), // Page showing all enquiries
                  ),
                );
              },
              child: const Text(
                "View All Enquiries",
                style: TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                String? userId = prefs.getString("user_id") ?? '0';
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminFeedbackPage(),
                  ),
                );
              },
              child: const Text(
                "View All Feedbacks",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}