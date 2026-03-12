import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FeedbackPage extends StatefulWidget {
  final int userId;

  const FeedbackPage({required this.userId, super.key});

  @override
  _FeedbackPageState createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController itemController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  int rating = 0;
  List feedbacks = [];
  final String baseUrl = 'http://10.0.2.2:8000'; // Localhost for emulator

  @override
  void initState() {
    super.initState();
    fetchFeedbacks();
  }

  // Fetch user's own feedbacks
  void fetchFeedbacks() async {
    try {
      final response =
          await http.get(Uri.parse('$baseUrl/my-feedback/${widget.userId}'));
      if (response.statusCode == 200) {
        setState(() {
          feedbacks = json.decode(response.body);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Failed to fetch feedbacks: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching feedbacks: $e')),
      );
    }
  }

  // Submit new feedback
  void submitFeedback() async {
    if (itemController.text.trim().isEmpty ||
        messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter item and feedback')),
      );
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/feedback?user_id=${widget.userId}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'item_type': itemController.text.trim(),
          'item_id': 0, // backend requires this
          'message': messageController.text.trim(),
          'rating': rating,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        itemController.clear();
        messageController.clear();
        setState(() => rating = 0);
        fetchFeedbacks();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Feedback submitted successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Error submitting feedback: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error submitting feedback: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ---------------- Item input ----------------
            TextField(
              controller: itemController,
              decoration: const InputDecoration(
                labelText: 'Item name/type',
              ),
            ),
            const SizedBox(height: 10),

            // ---------------- Feedback input ----------------
            TextField(
              controller: messageController,
              decoration: const InputDecoration(
                labelText: 'Your feedback',
              ),
            ),
            const SizedBox(height: 10),

            // ---------------- Rating stars ----------------
            Row(
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                  ),
                  onPressed: () {
                    setState(() {
                      rating = index + 1;
                    });
                  },
                );
              }),
            ),

            // ---------------- Submit button ----------------
            ElevatedButton(
              onPressed: submitFeedback,
              child: const Text('Submit Feedback'),
            ),
            const Divider(),

            // ---------------- Feedback list ----------------
            Expanded(
              child: feedbacks.isEmpty
                  ? const Center(child: Text('No feedback yet'))
                  : ListView.builder(
                      itemCount: feedbacks.length,
                      itemBuilder: (context, index) {
                        final f = feedbacks[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Item typed by user
                                Text(
                                  "Item: ${f['item_type']}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                const SizedBox(height: 5),

                                // Feedback message
                                Text(
                                  f['message'] ?? '',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                const SizedBox(height: 5),

                                // Rating stars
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

                                // Optional: timestamp
                                if (f['created_at'] != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Text(
                                      "Created: ${f['created_at']}",
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.grey),
                                    ),
                                  ),
                              ],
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