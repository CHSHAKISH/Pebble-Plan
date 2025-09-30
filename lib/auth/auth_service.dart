import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Get instances of Firebase Auth and Firestore
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign In
  Future<UserCredential> signInWithEmailPassword(
      String email, String password) async {
    try {
      // Attempt to sign the user in
      UserCredential userCredential =
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      // Re-throw the original exception to be handled in the UI
      throw e;
    }
  }

  // Sign Up
  Future<UserCredential> signUpWithEmailPassword(
      String fullName, String email, String password) async {
    try {
      // Attempt to create a new user
      UserCredential userCredential =
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // After creating the user, create a new document for the user in the 'users' collection
      _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'fullName': fullName,
        'email': email,
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      // Re-throw the original exception to be handled in the UI
      throw e;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    return await _firebaseAuth.signOut();
  }
}

