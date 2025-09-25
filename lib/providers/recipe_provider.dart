import 'package:flutter/material.dart';
import 'package:recipeapp/services/API_services.dart';
import '../models/recipe_model.dart';



class RecipeProvider extends ChangeNotifier {
final ApiService _api = ApiService();
List<Recipe> recipes = [];
bool isLoading = false;
String? error;


Future<void> loadRecipes() async {
isLoading = true; error = null; notifyListeners();
try {
recipes = await _api.fetchRecipes();
} catch (e) {
error = e.toString();
} finally {
isLoading = false; notifyListeners();
}
}


List<Recipe> filterByMealType(String meal) {
return recipes.where((r) => r.mealType.contains(meal)).toList();
}
}