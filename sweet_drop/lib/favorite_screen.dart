import 'package:flutter/material.dart';
import 'favorites_data.dart';
import 'recipe_details_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE7EF),
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        iconTheme: const IconThemeData(color: Color(0xFFCE5A7A)),
        elevation: 0,
        title: const Text(
          "Favorites",
          style: TextStyle(
            color: Color(0xFFCE5A7A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: favoriteRecipes.isEmpty
          ? const Center(
              child: Text(
                "No favorites added yet 💗",
                style: TextStyle(fontSize: 20, color: Color(0xFFCE5A7A)),
              ),
            )
          : ListView.builder(
              itemCount: favoriteRecipes.length,
              itemBuilder: (context, index) {
                final recipe = favoriteRecipes[index];

                return Card(
                  color: Colors.white.withOpacity(0.9),
                  margin: const EdgeInsets.symmetric(
                      horizontal: 15, vertical: 10),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(recipe["image"], width: 60),
                    ),
                    title: Text(
                      recipe["name"],
                      style: const TextStyle(
                        color: Color(0xFFCE5A7A),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeDetailsScreen(
                            name: recipe["name"],
                            image: recipe["image"],
                            ingredients:
                                List<String>.from(recipe["ingredients"]),
                            steps: List<String>.from(recipe["steps"]),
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
