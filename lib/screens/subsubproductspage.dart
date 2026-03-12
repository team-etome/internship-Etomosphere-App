import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'productdetailspage.dart';

class SubSubProductsPage extends StatefulWidget {
  final int subProductId;
  final String subProductName;

  const SubSubProductsPage({
    super.key,
    required this.subProductId,
    required this.subProductName,
  });

  @override
  State<SubSubProductsPage> createState() =>
      _SubSubProductsPageState();
}

class _SubSubProductsPageState
    extends State<SubSubProductsPage> {
  List subSubProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSubSubProducts();
  }

  Future<void> fetchSubSubProducts() async {
    try {
      final response = await http.get(
        Uri.parse(
            "http://10.0.2.2:8000/subsubproducts/${widget.subProductId}"),
      );

      if (response.statusCode == 200) {
        setState(() {
          subSubProducts = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        print("Failed to load sub-sub-products");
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
          widget.subProductName,
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : subSubProducts.isEmpty
              ? const Center(
                  child: Text(
                    "No Items Found",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: subSubProducts.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = subSubProducts[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailsPage(
                              subSubProduct: item,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius:
                                    const BorderRadius.vertical(
                                        top: Radius.circular(14)),
                                child: Image.network(
                                  "http://10.0.2.2:8000/${item['image_url']}",
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 8),
                              child: Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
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