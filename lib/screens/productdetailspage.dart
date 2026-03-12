import 'package:flutter/material.dart';
import 'enquiresales.dart';

class ProductDetailsPage extends StatelessWidget {
  final Map subSubProduct;

  const ProductDetailsPage({
    super.key,
    required this.subSubProduct,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          subSubProduct['name'],
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 PRODUCT IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                "http://10.0.2.2:8000/${subSubProduct['image_url']}",
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 PRODUCT NAME
            Text(
              subSubProduct['name'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            /// 🔹 DESCRIPTION
            Text(
              subSubProduct['description'] ??
                  "No description available",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 30),

            /// 🔹 ENQUIRE SALES BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EnquireSalesPage(
                        productName: subSubProduct['name'],
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Enquire Sales",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}