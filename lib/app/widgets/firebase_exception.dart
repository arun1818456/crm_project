import 'package:crm_project/app/values/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseErrorHandler {
  static String getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-email':
          return 'The email address is badly formatted.';
        case 'wrong-password':
          return 'Incorrect password provided for this user.';
        case 'invalid-credential':
          return 'Email/Password is Wrong';
        case 'user-not-found':
          return 'No user found for this email.';
        case 'email-already-in-use':
          return 'The account already exists for that email.';
        case 'user-disabled':
          return 'This account has been disabled. Please contact support.';
        case 'operation-not-allowed':
          return 'Operation not allowed. Please check your configuration.';
        case 'too-many-requests':
          return 'Too many requests. Please try again later.';
        case 'network-request-failed':
          return 'No internet connection. Please try again.';
        default:
          return 'An unknown error occurred. Please try again.';
      }
    } else if (error is FirebaseException) {
      // Handle other Firebase exceptions if needed
      return 'A Firebase error occurred: ${error.message}';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }

  static void showError( dynamic error) {
    final message = getErrorMessage(error);
    Message().toast(message, error: true);
  }
}
