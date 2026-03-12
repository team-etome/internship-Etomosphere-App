import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'subsubproductspage.dart'; // 👈 next level page

class SubProductsPage extends StatefulWidget {
  final int productId;
  final String productName;

  const SubProductsPage({
    super.key,
    required this.productId,
    required this.productName,
  });

  @override
  State<SubProductsPage> createState() => _SubProductsPageState();
}

class _SubProductsPageState extends State<SubProductsPage> {
  List subProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSubProducts();
  }

  Future<void> fetchSubProducts() async {
    try {
      final response = await http.get(
        Uri.parse(
            "http://10.0.2.2:8000/subproducts/${widget.productId}"),
      );

      if (response.statusCode == 200) {
        setState(() {
          subProducts = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        print("Failed to load subproducts");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.productName,
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : subProducts.isEmpty
              ? const Center(
                  child: Text(
                    "No Sub Products Found",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: subProducts.length,
                  itemBuilder: (context, index) {
                    final subProduct = subProducts[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                      child: ListTile(
                        contentPadding:
                            const EdgeInsets.all(12),
                        leading: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(8),
                          child: Image.network(
                            "http://10.0.2.2:8000/${subProduct['image_url']}",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          subProduct['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing:
                            const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  SubSubProductsPage(
                                subProductId:
                                    subProduct['id'],
                                subProductName:
                                    subProduct['name'],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}