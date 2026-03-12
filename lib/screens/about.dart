import 'dart:async';
import 'package:etomosphere_app/screens/appdrawer.dart';
import 'package:flutter/material.dart';
// import 'contact.dart';
// import 'mainnavigation.dart';
import 'returnrefund.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<Map<String, String>> slides = [
    {
      "image": "assets/images/abouthorizon.jpg",
      "title": "Converging Horizons",
      "description":
          "Etomosphere is where technology, education, and community unite. We are building a future-ready ecosystem that empowers schools and institutions."
    },
    {
      "image": "assets/images/pic28.png",
      "title": "Future-Ready Classrooms",
      "description":
          "Our solutions prepare students for the future with modern classroom technology supporting remote learning and innovation."
    },
    {
      "image": "assets/images/pic10.jpg",
      "title": "Shaping the Future of Learning",
      "description":
          "Etomosphere unites trusted products and technologies into a connected system that builds better learning environments."
    },
    {
      "image": "assets/images/aboutmission.jpg",
      "title": "Our Mission",
      "description":
          "To transform education through intelligent, connected solutions that empower teachers, engage learners, and elevate the entire learning experience beyond traditional boundaries."
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_currentPage < slides.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text(
          "About Us",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Column(
        children: [

          /// 🔹 SLIDER
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: slides.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20)),
                          child: Image.asset(
                            slides[index]["image"]!,
                            height: 300,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Text(
                                slides[index]["title"]!,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 15),
                              Text(
                                slides[index]["description"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          /// 🔹 RETURN & REFUND BUTTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: const Text(
                  "Return & Refund Policy",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReturnRefundPage(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      /// 🔹 SAME BOTTOM NAVIGATION
      // bottomNavigationBar: const MainNavigation(currentIndex: 3),
    );
  }
}
