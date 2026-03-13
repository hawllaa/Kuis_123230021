import 'package:flutter/material.dart';
import 'package:kuis21/pages/about.dart';
import 'package:kuis21/pages/detail_order.dart';
import 'package:kuis21/pages/login_page.dart';
import 'package:kuis21/model/listmenu.dart'; 

class FoodListPage extends StatelessWidget {
  final String username;
  const FoodListPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF2D8),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => aboutPage(username: 'Hawla')));
              },
              child: const Icon(Icons.info, color: Color(0xFF4E342E), size: 40),
            ),
            const SizedBox(width: 12),
            Text(
              "Selamat Datang $username!",
              style: const TextStyle(
                color: Color(0xFF4E342E),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Color(0xFF4E342E), size: 30),
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final food = menuItems[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9E9C3),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFF2C5E8A), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade400),
                    image: DecorationImage(
                      image: AssetImage('assets/piring.jpeg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4E342E),
                        ),
                      ),
                      Text(
                        "Rp ${food.price}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7FB2D5),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 35,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => FoodDetailPage(food: food)));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7FB2D5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(color: Color.fromRGBO(50, 106, 155, 1)),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Pesan",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}