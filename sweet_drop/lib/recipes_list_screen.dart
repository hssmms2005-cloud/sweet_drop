import 'package:flutter/material.dart';
import 'recipe_details_screen.dart';
import 'dart:ui';

class RecipesListScreen extends StatelessWidget {
  final String category;

  const RecipesListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // ----------------------------------------
    // البيانات مع روابط الدوال
    // ----------------------------------------
    final Map<String, List<Map<String, String>>> data = {
      "Cakes": [
        {
          "name": "Matilda Cake",
          "image": "https://i.pinimg.com/1200x/a0/9e/c5/a09ec57c66dfa6ec9ce33d8b9a9c0a34.jpg",
          "open": "matilda"
        },
        {
          "name": "Vanilla Cake",
          "image": "https://i.pinimg.com/1200x/26/e2/cd/26e2cd824c8476b6db352daa8dcbf59f.jpg",
          "open": "vanilla"
        },
        {
          "name": "Red Velvet",
          "image": "https://i.pinimg.com/1200x/63/ce/84/63ce84cf5b948ecf95304a25ce8b5834.jpg",
          "open": "red"
        },
      ],

      "Cookies": [
        {
          "name": "Classic Cookies",
          "image": "https://i.pinimg.com/1200x/e1/41/96/e14196398d8c6328171679db720642ce.jpg",
          "open": "classic"
        },
        {
          "name": "Brownies",
          "image": "https://i.pinimg.com/1200x/b1/db/98/b1db98a8182316a568052e8cdb3e88d9.jpg",
          "open": "brownies"
        },
        {
          "name": "Double Chocolate Cookies",
          "image": "https://i.pinimg.com/1200x/2b/20/c3/2b20c30c786064b0276c59aa4123dcc7.jpg",
          "open": "double"
        },
      ],

      "Cold Desserts": [
        {
          "name": "Tiramisu",
          "image": "https://i.pinimg.com/1200x/0e/c2/89/0ec289492947872976c5c52215280faa.jpg",
          "open": "tiramisu"
        },
        {
          "name": "Truffle Mango",
          "image": "https://i.pinimg.com/1200x/ed/eb/19/edeb19f3850feedac93693e318ef521f.jpg",
          "open": "mango"
        },
        {
          "name": "Cheesecake",
          "image": "https://i.pinimg.com/1200x/6f/e1/c5/6fe1c5185ac0cb278416a3c6ad36fb3c.jpg",
          "open": "cheesecake"
        },
      ],
    };

    final recipes = data[category] ?? [];

    return Scaffold(
      body: Stack(
        children: [
          // خلفية ضبابية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://i.pinimg.com/1200x/57/d2/24/57d224f69f9ae4e806d04ba7a0037965.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(color: Colors.white.withOpacity(0)),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عنوان القسم
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    category,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFCE5A7A),
                    ),
                  ),
                ),

                // شبكة الكروت
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.80,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                    ),
                    itemCount: recipes.length,
                    itemBuilder: (context, index) {
                      final recipe = recipes[index];

                      return GestureDetector(
                        onTap: () {
                          switch (recipe["open"]) {
                            case "matilda":
                              openMatilda(context);
                              break;
                            case "vanilla":
                              openVanilla(context);
                              break;
                            case "red":
                              openRedVelvet(context);
                              break;
                            case "classic":
                              openClassicCookies(context);
                              break;
                            case "brownies":
                              openBrownies(context);
                              break;
                            case "double":
                              openDoubleCookies(context);
                              break;
                            case "tiramisu":
                              openTiramisu(context);
                              break;
                            case "mango":
                              openMangoTruffle(context);
                              break;
                            case "cheesecake":
                              openCheesecake(context);
                              break;
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(18),
                                  topRight: Radius.circular(18),
                                ),
                                child: Image.network(
                                  recipe["image"]!,
                                  height: 110,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  recipe["name"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFCE5A7A),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
