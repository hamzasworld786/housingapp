// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'package:stacked_services/stacked_services.dart';
// import 'package:real_estate_app/app/app.locator.dart';
// import 'package:real_estate_app/app/app.router.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class LoginViewModel extends BaseViewModel {
//   final _navigationService = locator<NavigationService>();
//   final _auth = FirebaseAuth.instance;

//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();

//   bool isPasswordVisible = false;
//   bool rememberMe = false;

//   void togglePasswordVisibility() {
//     isPasswordVisible = !isPasswordVisible;
//     notifyListeners();
//   }

//   void toggleRememberMe(bool? value) {
//     rememberMe = value ?? false;
//     notifyListeners();
//   }

//   Future<void> login() async {
//     setBusy(true);

//     try {
//       // Try signing in
//       await _auth.signInWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'user-not-found') {
//         // Auto-create account if user does not exist
//         await _auth.createUserWithEmailAndPassword(
//           email: emailController.text.trim(),
//           password: passwordController.text.trim(),
//         );
//       } else {
//         // Other errors (wrong password, invalid email, etc.)
//         setBusy(false);
//         return;
//       }
//     }

//     setBusy(false);

//     // ✅ Navigate to Home after login/signup
//     _navigationService.replaceWithHomeView();
//   }
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:real_estate_app/app/app.locator.dart';
import 'package:real_estate_app/app/app.router.dart';

class LoginViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final _auth = FirebaseAuth.instance;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool rememberMe = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleRememberMe(bool? value) {
    rememberMe = value ?? false;
    notifyListeners();
  }

  /// Handles login + auto sign-up if user not found
  Future<void> login() async {
    setBusy(true);

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    try {
      // Try signing in
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      _showMessage("Login successful!");
      _navigationService.replaceWithHomeView();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        try {
          // Auto-create account
          await _auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );

          _showMessage("Account created & logged in!");
          _navigationService.replaceWithHomeView();
        } on FirebaseAuthException catch (e) {
          _showMessage("Signup failed: ${e.message}");
        }
      } else if (e.code == 'wrong-password') {
        _showMessage("Wrong password provided");
      } else if (e.code == 'invalid-email') {
        _showMessage("Invalid email format");
      } else {
        _showMessage("Login failed: ${e.message}");
      }
    } catch (e) {
      _showMessage("Unexpected error: $e");
    }

    setBusy(false);
  }

  void _showMessage(String message) {
    final context = StackedService.navigatorKey!.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
    }
  }
}
