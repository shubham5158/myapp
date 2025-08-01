import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Register User
  Future<User?> registerUser({
    required String fullName,
    required String email,
    required String password,
    required String mobile,
    required String countryCode,
  }) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = result.user;

      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'fullName': fullName,
          'email': email,
          'mobile': '$countryCode $mobile',
        });
        FirebaseAuth.instance.setLanguageCode('en');
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Registration failed";
    }
  }
}