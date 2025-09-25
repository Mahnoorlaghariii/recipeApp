import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recipe_model.dart';
import '../../providers/cart_provider.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({Key? key, required this.recipe}) : super(key: key);

  @override
  _RecipeDetailScreenState createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  int servings = 1;

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row: text info on left + image on right
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side (info)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(recipe.name,
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(
                        "${recipe.cuisine} • ${recipe.difficulty} • ${recipe.prepTimeMinutes + recipe.cookTimeMinutes} mins",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16),

                      // Nutrition circles inline
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          _buildNutritionCircle(
                              "${recipe.caloriesPerServing}", "Calories", "Kcal"),
                          const SizedBox(width: 20),
                          _buildNutritionCircle(
                              "${recipe.servings}", "Servings", ""),
                          const SizedBox(width: 20),
                          _buildNutritionCircle(
                              "${recipe.rating}", "Rating", "★"),
                        ],
                      ),
                    ],
                  ),
                ),

                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: recipe.image.isNotEmpty
                      ? Image.network(
                          recipe.image,
                          height: 190,
                          width: 190,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          height: 190,
                          width: 190,
                          color: Colors.grey[200],
                          child: Icon(Icons.restaurant, size: 50),
                        ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            
            Text("Ingredients",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...recipe.ingredients.map((ing) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text("• $ing"),
                )),
            const SizedBox(height: 20),

    
            Text("Recipe Preparation",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...recipe.instructions.asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text("Step ${e.key + 1}: ${e.value}"),
                )),
            const SizedBox(height: 80),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            cart.addToCart(recipe, servings: servings);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('Added $servings x ${recipe.name}'),
            ));
          },
          child: Text(
            "Add to Cart",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

 
  Widget _buildNutritionCircle(String value, String label, String unit) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (unit.isNotEmpty)
                  Text(
                    unit,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}
