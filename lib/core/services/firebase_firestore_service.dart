import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:iti_cu/core/common_model/app_user.dart';

class FirebaseFirestoreService {
  FirebaseFirestoreService._();

  static final FirebaseFirestore _instance = FirebaseFirestore.instance;

  //save user data
  static Future<void> saveUserData(AppUser user) async {
    try {
      await _instance.collection("users").doc(user.uid).set(user.toMap());
    } on FirebaseException catch (e) {
      rethrow;
    }
  }

  static Future<void> updateUserData(AppUser user) async {
    await _instance.collection("users").doc(user.uid).update(user.toMap());
  }

  static Future<AppUser> getUserData(String uid) async {
    final docSnapshot = await _instance.collection("users").doc(uid).get();
    final Map<String, dynamic> userData =
        docSnapshot.data() as Map<String, dynamic>;

    return AppUser.fromMap(userData);
  }
}
