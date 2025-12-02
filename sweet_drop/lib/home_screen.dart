import 'package:flutter/material.dart';
import 'recipes_list_screen.dart'; // صفحة الوصفات — عدليها لاحقاً
import 'dart:ui';
import 'settings_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الخلفية مع الضباب
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://i.pinimg.com/1200x/57/d2/24/57d224f69f9ae4e806d04ba7a0037965.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                color: Colors.white.withOpacity(0),
              ),
            ),
          ),

          // المحتوى
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان
  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Categories",
            style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFFCE5A7A),
      ),
    ),

  IconButton(
      icon: Icon(
        Icons.settings,
        size: 30,
        color: Color(0xFFCE5A7A),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        );
      },
    ),
  ],
),

                  const SizedBox(height: 20),

                  // القائمة
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          buildCategoryCard(
                            context: context,
                            title: "Cakes",
                            imageUrl:
                                "https://i.pinimg.com/1200x/d2/07/0c/d2070c485d046031b4c2d2adba639c41.jpg",
                          ),
                          buildCategoryCard(
                            context: context,
                            title: "Cookies",
                            imageUrl:
                                "https://i.pinimg.com/1200x/5e/37/92/5e37928d655d4e929d4bd63b88cc0ba9.jpg",
                          ),
                          buildCategoryCard(
                            context: context,
                            title: "Cold Desserts",
                            imageUrl:
                                "https://i.pinimg.com/1200x/1c/5b/5a/1c5b5a2e05cb3a51e097a70b8ba6c358.jpg",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت للكرت
  Widget buildCategoryCard({
    required BuildContext context,
    required String title,
    required String imageUrl,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipesListScreen(category: title,),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(12),
        height: 120, // حجم أكبر
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imageUrl,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Color(0xFFCE5A7A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
