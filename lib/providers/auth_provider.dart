// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = true;

  User? get user => _user;
  bool get isLoading => _isLoading;

  AuthProvider() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      _user = user;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<bool> signUp(String email, String password, String displayName) async {
    _isLoading = true;
    notifyListeners();

    final result = await FirebaseService.signUp(email, password, displayName);

    _isLoading = false;
    notifyListeners();

    return result != null;
  }

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await FirebaseService.signIn(email, password);

    _isLoading = false;
    notifyListeners();

    return result != null;
  }

  Future<void> signOut() async {
    await FirebaseService.signOut();
  }
}
