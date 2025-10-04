import 'dart:developer' as developer;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  User? _user;

  User? get user => _user;

  AuthProvider() {
    _auth.authStateChanges().listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  Future<void> signUp(String email, String password) async {
    try {
      final UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
      if (_user != null) {
        await _firestore.collection('users').doc(_user!.uid).set({
          'uid': _user!.uid,
          'email': _user!.email,
        });
      }
      notifyListeners();
    } on FirebaseAuthException catch (e, s) {
      developer.log(
        'Failed to sign up',
        name: 'my_app.auth',
        error: e,
        stackTrace: s,
        level: 1000,
      );
      rethrow;
    } catch (e, s) {
      developer.log(
        'An unexpected error occurred during sign up',
        name: 'my_app.auth',
        error: e,
        stackTrace: s,
        level: 1000,
      );
      rethrow;
    }
  }

  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e, s) {
      developer.log(
        'Failed to sign in',
        name: 'my_app.auth',
        error: e,
        stackTrace: s,
        level: 1000,
      );
      rethrow;
    } catch (e, s) {
      developer.log(
        'An unexpected error occurred during sign in',
        name: 'my_app.auth',
        error: e,
        stackTrace: s,
        level: 1000,
      );
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
