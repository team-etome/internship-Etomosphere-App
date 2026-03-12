import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AdminEnquiriesOnlyPage extends StatefulWidget {
  const AdminEnquiriesOnlyPage({super.key});

  @override
  State<AdminEnquiriesOnlyPage> createState() => _AdminEnquiriesOnlyPageState();
}

class _AdminEnquiriesOnlyPageState extends State<AdminEnquiriesOnlyPage> {
  List enquiries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchEnquiries();
  }

  // ---------------- FETCH ENQUIRIES ----------------
  Future<void> fetchEnquiries() async {
    setState(() => isLoading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("user_id"); // Admin user ID
      if (userId == null || userId.isEmpty) {
        setState(() => isLoading = false);
        return;
      }

      final response = await http.get(
        Uri.parse("http://10.0.2.2:8000/admin/enquiries/$userId"),
      );

      setState(() {
        enquiries = response.statusCode == 200 ? jsonDecode(response.body) : [];
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print("Fetch error: $e");
    }
  }

  // ---------------- DELETE ENQUIRY ----------------
  Future<void> deleteEnquiry(int id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("user_id");
      if (userId == null || userId.isEmpty) return;

      await http.delete(
        Uri.parse("http://10.0.2.2:8000/enquiry/$id/$userId"),
      );

      fetchEnquiries();
    } catch (e) {
      print("Delete error: $e");
    }
  }

  // ---------------- SEND REPLY ----------------
  Future<void> sendReply(int enquiryId, String replyText) async {
    try {
      await http.put(
        Uri.parse("http://10.0.2.2:8000/enquiry/reply/$enquiryId"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"reply": replyText}),
      );

      fetchEnquiries();
    } catch (e) {
      print("Reply error: $e");
    }
  }

  // ---------------- REPLY DIALOG ----------------
  void showReplyDialog(int enquiryId) {
    TextEditingController replyController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Reply to Enquiry"),
          content: TextField(
            controller: replyController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: "Type your reply here",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (replyController.text.trim().isNotEmpty) {
                  sendReply(enquiryId, replyController.text.trim());
                }
                Navigator.pop(context);
              },
              child: const Text("Send"),
            ),
          ],
        );
      },
    );
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Admin - Enquiries",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : enquiries.isEmpty
              ? const Center(
                  child: Text(
                    "No enquiries found",
                    style: TextStyle(color: Colors.black),
                  ),
                )
              : ListView.builder(
                  itemCount: enquiries.length,
                  itemBuilder: (context, index) {
                    final enquiry = enquiries[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Name: ${enquiry['name']}"),
                            Text("Email: ${enquiry['email']}"),
                            Text("Phone: ${enquiry['phone']}"),
                            Text("Product: ${enquiry['product']}"),
                            const SizedBox(height: 6),
                            Text("Message: ${enquiry['message']}"),
                            const SizedBox(height: 10),
                            if (enquiry['reply'] != null)
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "Reply: ${enquiry['reply']}",
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                if (enquiry['reply'] == null)
                                  TextButton(
                                    onPressed: () => showReplyDialog(enquiry['id']),
                                    child: const Text(
                                      "Reply",
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                TextButton(
                                  onPressed: () => deleteEnquiry(enquiry['id']),
                                  child: const Text(
                                    "Delete",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}