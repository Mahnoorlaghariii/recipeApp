import 'package:flutter/material.dart';
import '../models/recipe_model.dart';


class CartItem {
final Recipe recipe;
int servings;
CartItem({required this.recipe, this.servings = 1});
}


class CartProvider extends ChangeNotifier {
final Map<int, CartItem> _items = {};


Map<int, CartItem> get items => _items;


void addToCart(Recipe recipe, {int servings = 1}) {
if (_items.containsKey(recipe.id)) {
_items[recipe.id]!.servings += servings;
} else {
_items[recipe.id] = CartItem(recipe: recipe, servings: servings);
}
notifyListeners();
}


void removeFromCart(int recipeId) {
_items.remove(recipeId);
notifyListeners();
}


void increment(int recipeId) {
if (_items.containsKey(recipeId)) {
_items[recipeId]!.servings++;
notifyListeners();
}
}


void decrement(int recipeId) {
if (!_items.containsKey(recipeId)) return;
if (_items[recipeId]!.servings > 1) {
_items[recipeId]!.servings--;
} else {
_items.remove(recipeId);
}
notifyListeners();
}


int get itemCount => _items.length;


int get totalServings => _items.values.fold(0, (s, it) => s + it.servings);


void clear() {
_items.clear();
notifyListeners();
}
}