import 'dart:async';
import 'package:flutter/material.dart';
import 'products.dart';
import 'appdrawer.dart';
// import 'mainnavigation.dart';

class HomePage extends StatefulWidget {
  
  const HomePage({
    super.key,
    
  });
  
 

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool _isSearching = false;
  String _searchQuery = '';

  late ScrollController _scrollController;
  late Timer _scrollTimer;

  final String runningText =
      "Shop from a wide range of educational and lifestyle products designed to enhance learning experiences. "
      "From smart devices to accessories, explore top brands and trusted solutions, all in one place.";

  final List<String> productImages = [
    'assets/images/pic1.jpg',
    'assets/images/pic2.jpg',
    'assets/images/pic3.jpg',
    'assets/images/pic4.jpg',
    'assets/images/pic5.jpg',
    'assets/images/pic6.jpg',
  ];

  late List<String> filteredImages;

  @override
  void initState() {
    super.initState();

    filteredImages = List.from(productImages);

    /// Auto image slider
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients && filteredImages.isNotEmpty) {
        _currentPage = (_currentPage + 1) % filteredImages.length;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });

    /// Running text scroll
    _scrollController = ScrollController();

    _scrollTimer =
        Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.offset;

        if (currentScroll >= maxScroll) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.jumpTo(currentScroll + 1);
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    _scrollTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      drawer:   const AppDrawer(),

      /// 🔍 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        title: _isSearching
            ? TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search products...',
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.toLowerCase();
                    filteredImages = productImages
                        .where((img) =>
                            img.toLowerCase().contains(_searchQuery))
                        .toList();
                  });
                },
              )
            : const Text(
                'Home',
                style: TextStyle(color: Colors.black),
              ),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _isSearching = false;
                  filteredImages = List.from(productImages);
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
        ],
      ),

      /// 🔹 BODY
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 TOP BANNER
          Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/images/home.png',
                height: 350,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🔹 TITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Text(
              'Our Products',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          /// 🔹 AUTO SCROLL PRODUCTS
          SizedBox(
            height: 200,
            child: filteredImages.isEmpty
                ? const Center(
                    child: Text(
                      'No products found',
                      style: TextStyle(color: Colors.black),
                    ),
                  )
                : PageView.builder(
                    controller: _pageController,
                    itemCount: filteredImages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            filteredImages[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
          ),

          const SizedBox(height: 12),

          /// 🔹 VIEW PRODUCTS BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 20, 120, 127),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductsPage(),
                    ),
                  );
                },
                child: const Text(
                  'View Products',
                  style: TextStyle(fontSize: 16,color: Colors.white),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          /// 🔹 RUNNING PARAGRAPH
          Container(
            height: 40,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    runningText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 50),
                  Text(
                    runningText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // /// 🔹 BOTTOM NAVIGATION
      // bottomNavigationBar: const MainNavigation(currentIndex: 0),
    );
  }
}