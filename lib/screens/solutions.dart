import 'dart:convert';
import 'package:etomosphere_app/screens/appdrawer.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'solutioncategorypage.dart';

class SolutionsPage extends StatefulWidget {
  const SolutionsPage({super.key});

  @override
  State<SolutionsPage> createState() => _SolutionsPageState();
}

class _SolutionsPageState extends State<SolutionsPage> {
  final TextEditingController _searchController = TextEditingController();

  List solutions = [];
  List filteredSolutions = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSolutions();
  }

  Future<void> fetchSolutions() async {
    try {
      final response =
          await http.get(Uri.parse("http://10.0.2.2:8000/solutions"));

      if (response.statusCode == 200) {
        setState(() {
          solutions = jsonDecode(response.body);
          filteredSolutions = solutions;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _searchSolutions(String query) {
    setState(() {
      filteredSolutions = solutions
          .where((item) => item['name']
              .toLowerCase()
              .contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Solutions",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// 🔍 SEARCH BAR
                TextField(
                  controller: _searchController,
                  onChanged: _searchSolutions,
                  decoration: InputDecoration(
                    hintText: "Search solutions",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🎓 EDUCOSYSTEM CARD
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18)),
                        child: Image.asset(
                          "assets/images/educosystem.png",
                          height: 170,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Educosystem",
                              style: TextStyle(
                                color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 6),
                            Text(
                                "Configure Your Perfect Solution",style: TextStyle(color: Colors.black),),
                            SizedBox(height: 8),
                            Text("✔ Devices",style: TextStyle(color: Colors.black),),
                            Text("✔ Software",style: TextStyle(color: Colors.black),),
                            Text("✔ Integrations",style: TextStyle(color: Colors.black),),
                            Text("✔ Real time updates",style: TextStyle(color: Colors.black),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// 🟦 HORIZONTAL SOLUTIONS
                SizedBox(
                  height: 230,
                  child: filteredSolutions.isEmpty
                      ? const Center(
                          child: Text(
                            "No solutions found",
                            style:
                                TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          scrollDirection:
                              Axis.horizontal,
                          itemCount:
                              filteredSolutions.length,
                          itemBuilder:
                              (context, index) {
                            final solution =
                                filteredSolutions[index];
                            return _horizontalCard(
                                solution);
                          },
                        ),
                ),
              ],
            ),

  // //     /// 🔻 BOTTOM NAVIGATION
  // //     bottomNavigationBar: BottomNavigationBar(
  // //       currentIndex: 2,
  // //       selectedItemColor: Colors.blue,
  // //       unselectedItemColor: Colors.grey,
  // //       type: BottomNavigationBarType.fixed,
  // //       items: const [
  // //         BottomNavigationBarItem(
  // //             icon: Icon(Icons.home),
  // //             label: "Home"),
  // //         BottomNavigationBarItem(
  // //             icon: Icon(Icons.shopping_cart),
  // //             label: "Products"),
  // //         BottomNavigationBarItem(
  // //             icon: Icon(Icons.build),
  // //             label: "Solutions"),
  // //         BottomNavigationBarItem(
  // //             icon: Icon(Icons.info),
  // //             label: "About"),
  // //         BottomNavigationBarItem(
  // //             icon: Icon(Icons.contact_mail),
  // //             label: "Contact"),
  //       ],
      // ),
    );
  }

  /// 🟦 Horizontal Card Widget
  Widget _horizontalCard(Map solution) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18)),
            child: Image.network(
              "http://10.0.2.2:8000/${solution['image_url']}",
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 8),
            child: Text(
              solution['name'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,color: Colors.black),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            width: 110,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 20, 120, 127),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SolutionCategoryPage(
                      solutionId: solution['id'],
                      solutionName:
                          solution['name'],
                      solutionImage:
                          solution['image_url'],
                    ),
                  ),
                );
              },
              child: const Text(
                "Configure",
                style: TextStyle(fontSize: 12,color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}