import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipeapp/screens/cart_screen.dart';
import 'package:recipeapp/screens/recipe_detail_screen.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/recipe_card.dart';
import '../../models/recipe_model.dart';

class RecipeListScreen extends StatefulWidget {
  @override
  _RecipeListScreenState createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final rp = Provider.of<RecipeProvider>(context, listen: false);
      if (rp.recipes.isEmpty) rp.loadRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final rp = Provider.of<RecipeProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Recipes'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                ),
                icon: Icon(Icons.shopping_cart),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cart.itemCount}',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: rp.isLoading
          ? Center(child: CircularProgressIndicator())
          : rp.error != null
          ? Center(child: Text('Error: ${rp.error}'))
          : GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: rp.recipes.length,
              itemBuilder: (context, i) {
                final Recipe r = rp.recipes[i];
                return RecipeCard(
                  recipe: r,
                  onAdd: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).addToCart(r);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added "${r.name}" to cart')),
                    );
                  },
                  onDetails: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RecipeDetailScreen(recipe: r,),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
