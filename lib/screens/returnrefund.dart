import 'package:flutter/material.dart';

class ReturnRefundPage extends StatelessWidget {
  const ReturnRefundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Return & Refund Policy",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      /// 🔹 BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [

            Text(
              "Return and Refund Policy",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 16),

            Text(
              "At Etome Works Ltd, we want you to be fully satisfied with your purchase. "
              "If you are not entirely happy with your product, we’re here to help. "
              "This Return and Refund Policy outlines how you can return a product, "
              "request a replacement, or obtain a refund.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 1
            Text(
              "1. Return Eligibility",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "We have a 30-day return policy, which means you have 30 days "
              "from the date of delivery to request a return.\n\n"
              "To be eligible for a return:\n"
              "- The product must be unused, uninstalled, and in the same condition that you received it.\n"
              "- The item must be in its original packaging, with all accessories, manuals, and tags intact.\n"
              "- You must provide the original invoice or proof of purchase.\n\n"
              "Please note that products returned without a valid request or approval will not be accepted.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 2
            Text(
              "2. How to Initiate a Return",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "To start a return, please contact us at info@etome.in with the following details:\n"
              "- Your full name\n"
              "- Order number\n"
              "- Product name and reason for return\n"
              "- Photographs of the product (if damaged or defective)\n\n"
              "Once your request is reviewed and approved, we will:\n"
              "- Provide you with a return shipping label, and\n"
              "- Send detailed instructions on how and where to send your package.\n\n"
              "The product must be shipped to our authorized service or return center "
              "at the address provided in our confirmation email. "
              "Items sent back without prior approval will not be accepted.\n\n"
              "For any questions regarding returns, you can also reach us at info@etome.in.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 3
            Text(
              "3. Damages and Issues",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Please inspect your order upon receipt and contact us immediately "
              "at info@etome.in if:\n"
              "- The item is defective or damaged, or\n"
              "- You have received the wrong product.\n\n"
              "We will evaluate the issue and arrange a replacement or refund as appropriate.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 4
            Text(
              "4. Non-Returnable / Non-Refundable Items",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Certain categories of items are not eligible for return or refund, including:\n"
              "- Software licenses, digital books, and downloadable content.\n"
              "- Customized or personalized items (including special configurations).\n"
              "- Opened consumables or accessories (such as stylus nibs, cleaning kits, etc.).\n"
              "- Products damaged due to improper handling, installation, or use.\n"
              "- Clearance or “sale” items.\n\n"
              "If you are unsure whether your product qualifies, please contact us before sending it back.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 5
            Text(
              "5. Exchanges",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "If you wish to exchange a product (e.g., due to wrong model or defect):\n"
              "- The quickest method is to return the original item as per this policy.\n"
              "- Once the return is approved, you can place a new order for the desired item.\n\n"
              "In some cases, direct exchanges may be possible based on stock availability.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 6
            Text(
              "6. Refunds",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Once we receive and inspect your returned product, we will notify you "
              "about the status of your refund.\n\n"
              "- If your return is approved, a refund will be processed within 7–10 business days "
              "to your original payment method.\n"
              "- Please note that banks or payment gateways may take additional time "
              "to reflect the amount in your account.\n"
              "- If more than 15 business days have passed since your refund approval, "
              "please contact us at info@etome.in.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 24),

            /// 7
            Text(
              "7. Cancellations",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Orders can be cancelled before dispatch by contacting us at info@etome.in. "
              "Once shipped, the order will fall under the return process mentioned above.",
              style: TextStyle(fontSize: 15, height: 1.6,color: Colors.black),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
