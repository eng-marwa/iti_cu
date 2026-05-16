import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  FirebaseAuthService._();

  static final FirebaseAuth _instant = FirebaseAuth.instance;

  static User? getCurrentUser() {
    return _instant.currentUser;
  }

  Future<void> signInAnon() async {
    await FirebaseAuth.instance.signInAnonymously();
  }

  //login
  static Future<User?> login(String email, String password) async {
    try {
      UserCredential userCredential = await _instant.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {
        return userCredential.user!;
      }
    } on FirebaseAuthException catch (e) {
      rethrow;
    }
    return null;
  }

  //register
  static Future<User?> register(String email, String password) async {
    try {
      UserCredential userCredential = await _instant
          .createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        return userCredential.user!;
      }
    } on FirebaseAuthException catch (e) {
      rethrow;
    }
    return null;
  }

  //logout
  static Future<void> logout() async {
    await _instant.signOut();
  }
}
