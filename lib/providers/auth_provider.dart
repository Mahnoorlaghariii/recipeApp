import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:recipeapp/services/firebase_services.dart';



class AuthProvider extends ChangeNotifier {
final FirebaseService _service = FirebaseService();
User? user;
bool isLoading = false;
String? error;


AuthProvider() {
user = _service.currentUser;
_service.authStateChanges().listen((u) {
user = u;
notifyListeners();
});
}


bool get isLoggedIn => user != null;


Future<void> signUp(String email, String password) async {
try {
isLoading = true; error = null; notifyListeners();
await _service.signUp(email, password);
} catch (e) {
error = e.toString();
} finally { isLoading = false; notifyListeners(); }
}


Future<void> signIn(String email, String password) async {
try {
isLoading = true; error = null; notifyListeners();
await _service.signIn(email, password);
} catch (e) {
error = e.toString();
} finally { isLoading = false; notifyListeners(); }
}


Future<void> signOut() async {
await _service.signOut();
}
}

