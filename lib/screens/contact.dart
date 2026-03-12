import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'appdrawer.dart';
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  final String phone = "+1 234 567 8900";
  final String email = "info@example.com";
  final String address = "1234 Business St, City, State";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Contact Us",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔵 HEADER SECTION
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color.fromARGB(255, 80, 214, 216), Color.fromARGB(255, 108, 215, 245)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(Icons.support_agent,
                      size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "Get in Touch",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "We’re here to help and answer any question you might have.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 📞 CALL CARD
            _contactCard(
              icon: Icons.call,
              title: "Call Us",
              subtitle: phone,
              onTap: () async {
  final Uri phoneUri = Uri(
    scheme: 'tel',
    path: phone,
  );

  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cannot open dialer")),
    );
  }
}
            ),

            const SizedBox(height: 14),

            /// 📧 EMAIL CARD
            _contactCard(
              icon: Icons.email,
              title: "Email Us",
              subtitle: email,
              onTap: () async {
                final Uri url = Uri.parse("mailto:$email");
                if (await canLaunchUrl(url)) {
                  await launchUrl(url);
                }
              },
            ),

            const SizedBox(height: 14),

            /// 📍 ADDRESS CARD
            _contactCard(
              icon: Icons.location_on,
              title: "Visit Us",
              subtitle: address,
              onTap: () {},
            ),

            const SizedBox(height: 20),

            /// 🗺 MAP PREVIEW
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                image: const DecorationImage(
                  image: AssetImage("assets/images/map_preview.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 📍 GET DIRECTIONS BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 80, 214, 216),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.navigation),
                label: const Text("Get Directions"),
                onPressed: () async {
                  final Uri url = Uri.parse(
                      "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}");

                  if (await canLaunchUrl(url)) {
                    await launchUrl(url,
                        mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 CONTACT CARD WIDGET
  Widget _contactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: Icon(icon, color: Colors.blue),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                        color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}