import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:recipeapp/models/recipe_model.dart';
import 'package:recipeapp/utils/consts.dart';



class ApiService {
final http.Client client;
ApiService({http.Client? client}) : client = client ?? http.Client();


Future<List<Recipe>> fetchRecipes() async {
final url = Uri.parse('${Constants.baseUrl}/recipes');
final response = await client.get(url);
if (response.statusCode == 200) {
final Map<String, dynamic> data = json.decode(response.body);
final List<dynamic> list = data['recipes'] ?? [];
return list.map((e) => Recipe.fromJson(e)).toList();
} else {
throw Exception('Failed to fetch recipes: ${response.statusCode}');
}
}
}