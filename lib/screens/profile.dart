import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'loginpage.dart';
import 'editprofile.dart';
import 'myenquiries.dart';   // ✅ Added
import 'feedback.dart'; // ✅ FeedbackPage import

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  String name = "";
  String email = "";
  String phone = "";
  String company = "";

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("user_id");

    final response = await http.get(
      Uri.parse("http://10.0.2.2:8000/profile/$userId"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        name = data["name"];
        email = data["email"];
        phone = data["phone"];
        company = data["company"] ?? "";
      });
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("user_id");

    await http.delete(
      Uri.parse("http://10.0.2.2:8000/profile/$userId"),
    );

    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.deepOrange,
              child: Icon(Icons.person, size: 60, color: Colors.black),
            ),
            const SizedBox(height: 20),

            _infoTile('Name', name),
            _infoTile('Email', email),
            _infoTile('Phone', phone),
            _infoTile('Company', company),

            const SizedBox(height: 15),

            // ✅ My Enquiries Button Added
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MyEnquiriesPage(),
                  ),
                );
              },
              child: const Text(
                "My Enquiries",
                style: TextStyle(color: Colors.black),
              ),
            ),

            const SizedBox(height: 10),

            // ✅ Give Feedback Button Added
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepOrange,
    minimumSize: const Size(double.infinity, 50),
  ),
  onPressed: () async {
    final prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("user_id") ?? '0';

    // Navigate to FeedbackPage where user will type item name/type
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackPage(
          userId: int.parse(userId),
        ),
      ),
    );
  },
  child: const Text(
    "Give Feedback",
    style: TextStyle(color: Colors.black),
  ),
),

const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: deleteAccount,
                  child: const Text('Delete account',
                      style: TextStyle(color: Colors.red)),
                ),
                GestureDetector(
                  onTap: logout,
                  child: const Text('Logout',
                      style: TextStyle(color: Colors.red)),
                ),
              ],
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EditProfilePage(),
            ),
          );
          loadProfile();
        },
        child: const Icon(Icons.edit),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const[
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          ),
        ],
      ),
      child: Text(
        "$label: $value",
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
        ),
      ),
    );
  }
}