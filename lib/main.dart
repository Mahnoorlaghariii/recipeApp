import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipeapp/firebase_options.dart';
import 'package:recipeapp/providers/auth_provider.dart';
import 'package:recipeapp/providers/cart_provider.dart';
import 'package:recipeapp/providers/recipe_provider.dart';
import 'package:recipeapp/screens/splash_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider()),
ChangeNotifierProvider(create: (_) => RecipeProvider()),
ChangeNotifierProvider(create: (_) => CartProvider()),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
title: 'Recipe Rover',
theme: ThemeData(primarySwatch: Colors.teal),
home: SplashScreen(), )
    ); 
  }
}


