
import 'dart:convert';
import 'package:etomosphere_app/screens/subproductspage.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'appdrawer.dart';
import 'home.dart';
import 'solutions.dart';
import 'about.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final TextEditingController _searchController = TextEditingController();

  List products = [];
  List filteredProducts = [];
  bool isLoading = true;

  int _selectedIndex = 1;
  String role = "";
  bool isRoleLoaded = false; // ✅ flag to ensure role is loaded

  @override
  void initState() {
    super.initState();
    fetchProducts();
    loadRole();
  }

  Future<void> loadRole() async {
    final prefs = await SharedPreferences.getInstance();
    String storedRole = prefs.getString("role") ?? "";
    print("Loaded role: $storedRole"); // 🔹 debug
    setState(() {
      role = storedRole.toLowerCase(); // normalize to lowercase
      isRoleLoaded = true;
    });
  }

  Future<void> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse("http://10.0.2.2:8000/products"));
      if (response.statusCode == 200) {
        setState(() {
          products = jsonDecode(response.body);
          filteredProducts = products;
          isLoading = false;
        });
      } else {
        print("Failed to load products");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _searchProducts(String query) {
    setState(() {
      filteredProducts = products
          .where((product) => product['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SolutionsPage()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AboutPage()),
      );
    }
  }

  void _deleteProduct(int productId) async {
    try {
      final response = await http.delete(Uri.parse("http://10.0.2.2:8000/products/$productId"));
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product deleted successfully')),
        );
        fetchProducts();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to delete product')),
        );
      }
    } catch (e) {
      print(e);
    }
  }

  void _editProduct(int productId, String currentName) {
    final TextEditingController _editController = TextEditingController(text: currentName);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Product'),
        content: TextField(
          controller: _editController,
          decoration: const InputDecoration(hintText: 'Product Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                final response = await http.put(
                  Uri.parse("http://10.0.2.2:8000/products/$productId"),
                  headers: {'Content-Type': 'application/json'},
                  body: jsonEncode({'name': _editController.text}),
                );
                if (response.statusCode == 200) {
                  fetchProducts();
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to update product')));
                }
              } catch (e) {
                print(e);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!isRoleLoaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text('Products', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      floatingActionButton: role == "admin"
          ? FloatingActionButton(
              onPressed: () {
                // Navigate to Add Product Page
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              onChanged: _searchProducts,
              decoration: InputDecoration(
                hintText: 'Search Products',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filteredProducts.isEmpty
                      ? const Center(
                          child: Text('No products found', style: TextStyle(color: Colors.grey)))
                      : GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.9,
                          children: filteredProducts.map((product) {
                            return _productCard(
                              context,
                              productId: product['id'],
                              image: "http://10.0.2.2:8000/${product['image_url']}",
                              title: product['name'],
                            );
                          }).toList(),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productCard(BuildContext context,
      {required int productId, required String image, required String title}) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SubProductsPage(productId: productId, productName: title)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                child: Image.network(image, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(title,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                        overflow: TextOverflow.ellipsis),
                  ),
                  if (role == 'admin') // ✅ show admin buttons only if role is admin
                    Row(
                      children: [
                        IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                            onPressed: () => _editProduct(productId, title)),
                        IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                            onPressed: () => _deleteProduct(productId)),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}