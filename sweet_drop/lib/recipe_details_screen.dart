import 'package:flutter/material.dart';
import 'favorites_data.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> steps;

  const RecipeDetailsScreen({
    super.key,
    required this.name,
    required this.image,
    required this.ingredients,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    bool isFav = favoriteRecipes.any((item) => item['name'] == name);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.7),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFCE5A7A)),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: const Color(0xFFCE5A7A),
            ),
            onPressed: () {
              if (isFav) {
                favoriteRecipes.removeWhere((item) => item['name'] == name);
              } else {
                favoriteRecipes.add({
                  "name": name,
                  "image": image,
                  "ingredients": ingredients,
                  "steps": steps,
                });
              }
              (context as Element).markNeedsBuild();
            },
          ),
        ],
      ),

      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.white.withOpacity(0.7),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    image,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFCE5A7A),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Ingredients",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: ingredients
                          .map((e) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  "• $e",
                                  style: const TextStyle(fontSize: 18),
                                ),
                              ))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Steps",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: steps
                          .asMap()
                          .entries
                          .map((entry) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 5),
                                child: Text(
                                  "${entry.key + 1}. ${entry.value}",
                                  style: const TextStyle(fontSize: 18),
                                ),
                              ))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 35),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------
// ---------------------- ALL RECIPES FUNCTIONS --------------------
// ----------------------------------------------------------------

// 1) Matilda Cake
void openMatilda(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Matilda Cake",
        image:
            "https://i.pinimg.com/1200x/a0/9e/c5/a09ec57c66dfa6ec9ce33d8b9a9c0a34.jpg",
        ingredients: [
          "2 cups flour",
          "1 cup sugar",
          "1 cup milk",
          "3 tbsp cocoa powder",
          "2 eggs",
          "1 tsp baking powder",
        ],
        steps: [
          "Preheat oven to 180°C.",
          "Mix dry ingredients.",
          "Add wet ingredients and mix.",
          "Bake for 40 minutes.",
        ],
      ),
    ),
  );
}

// 2) Vanilla Cake
void openVanilla(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Vanilla Cake",
        image:
            "https://i.pinimg.com/1200x/26/e2/cd/26e2cd824c8476b6db352daa8dcbf59f.jpg",
        ingredients: [
          "2 cups flour",
          "1 cup sugar",
          "1/2 cup butter",
          "1 cup milk",
          "2 eggs",
          "2 tsp vanilla",
          "1 tsp baking powder",
        ],
        steps: [
          "Preheat oven.",
          "Mix dry ingredients.",
          "Whisk butter and sugar.",
          "Add eggs and vanilla.",
          "Add milk.",
          "Bake 30–35 min.",
        ],
      ),
    ),
  );
}

// 3) Red Velvet
void openRedVelvet(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Red Velvet",
        image:
            "https://i.pinimg.com/1200x/63/ce/84/63ce84cf5b948ecf95304a25ce8b5834.jpg",
        ingredients: [
          "2 cups flour",
          "1 cup sugar",
          "2 eggs",
          "1 cup buttermilk",
          "2 tbsp cocoa",
        ],
        steps: [
          "Heat oven.",
          "Mix dry ingredients.",
          "Mix wet ingredients.",
          "Add color.",
          "Bake 30–40 min.",
        ],
      ),
    ),
  );
}

// 4) Classic Cookies
void openClassicCookies(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Classic Cookies",
        image:
            "https://i.pinimg.com/1200x/e1/41/96/e14196398d8c6328171679db720642ce.jpg",
        ingredients: [
          "2 cups flour",
          "1 cup sugar",
          "1 cup chocolate chips",
          "1/2 cup butter",
          "1 egg",
          "1 tsp vanilla",
        ],
        steps: [
          "Mix butter & sugar.",
          "Add egg & vanilla.",
          "Add flour + chips.",
          "Bake 12 min.",
        ],
      ),
    ),
  );
}

// 5) Brownies
void openBrownies(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Brownies",
        image:
            "https://i.pinimg.com/1200x/b1/db/98/b1db98a8182316a568052e8cdb3e88d9.jpg",
        ingredients: [
          "1 cup melted chocolate",
          "1/2 cup butter",
          "1 cup sugar",
          "2 eggs",
          "1 cup flour",
        ],
        steps: [
          "Mix chocolate & butter.",
          "Add sugar & eggs.",
          "Add flour.",
          "Bake 20–25 min.",
        ],
      ),
    ),
  );
}

// 6) Double Chocolate Cookies
void openDoubleCookies(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Double Chocolate Cookies",
        image:
            "https://i.pinimg.com/1200x/2b/20/c3/2b20c30c786064b0276c59aa4123dcc7.jpg",
        ingredients: [
          "2 cups flour",
          "1/2 cup cocoa",
          "1 cup sugar",
          "1 cup chocolate chunks",
          "1/2 cup butter",
          "2 eggs",
        ],
        steps: [
          "Mix dry.",
          "Mix wet.",
          "Combine.",
          "Bake 10–12 min.",
        ],
      ),
    ),
  );
}

// 7) Tiramisu
void openTiramisu(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Tiramisu",
        image:
            "https://i.pinimg.com/1200x/0e/c2/89/0ec289492947872976c5c52215280faa.jpg",
        ingredients: [
          "Ladyfingers",
          "Coffee",
          "Cream",
          "Cocoa",
        ],
        steps: [
          "Dip ladyfingers.",
          "Layer cream.",
          "Dust cocoa.",
        ],
      ),
    ),
  );
}

// 8) Cheesecake
void openCheesecake(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Cheesecake",
        image:
            "https://i.pinimg.com/1200x/6f/e1/c5/6fe1c5185ac0cb278416a3c6ad36fb3c.jpg",
        ingredients: [
          "Cream cheese",
          "Sugar",
          "Biscuits",
          "Butter",
        ],
        steps: [
          "Mix biscuits & butter.",
          "Mix cheese & sugar.",
          "Layer them.",
          "Chill 3 hours.",
        ],
      ),
    ),
  );
}
// 9) Mango Truffle
void openMangoTruffle(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RecipeDetailsScreen(
        name: "Truffle Mango",
        image:
            "https://i.pinimg.com/1200x/ed/eb/19/edeb19f3850feedac93693e318ef521f.jpg",
        ingredients: [
          "2 cups mango puree",
          "1 cup whipping cream",
          "1/3 cup sugar",
          "Crushed biscuits",
          "Fresh mango cubes",
        ],
        steps: [
          "Whisk cream with sugar until fluffy.",
          "Layer crushed biscuits at the bottom.",
          "Add a layer of mango puree.",
          "Add a layer of cream.",
          "Repeat layers and top with mango cubes.",
          "Chill for 1–2 hours before serving.",
        ],
      ),
    ),
  );
}

