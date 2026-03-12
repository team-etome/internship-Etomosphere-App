import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class SolutionProductsPage extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const SolutionProductsPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<SolutionProductsPage> createState() =>
      _SolutionProductsPageState();
}

class _SolutionProductsPageState
    extends State<SolutionProductsPage> {

  List products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse(
            "http://10.0.2.2:8000/solution-products/${widget.categoryId}"),
      );

      if (response.statusCode == 200) {
        setState(() {
          products = jsonDecode(response.body);
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> _openAmazon(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri,
        mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 20, 120, 127),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          widget.categoryName,
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : products.isEmpty
                ? const Center(
                    child: Text(
                      "No products found",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.75,
                    children: products.map((product) {
                      return _productCard(product);
                    }).toList(),
                  ),
      ),
    );
  }

  Widget _productCard(Map product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(
                      top: Radius.circular(16)),
              child: Image.network(
                "http://10.0.2.2:8000/${product['image_url']}",
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              product['name'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Colors.black
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 6),

          SizedBox(
  width: 130,
  height: 30,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orange,
    ),
    onPressed: () {
      if (product['amazon_link'] != null &&
          product['amazon_link'] != "") {
        _openAmazon(product['amazon_link']);
      }
    },
    child: const Text(
      "View on Amazon",
      style: TextStyle(fontSize: 11),
    ),
  ),
),
//fhdusfh
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}