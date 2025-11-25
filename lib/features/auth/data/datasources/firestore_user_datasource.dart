import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finfix/features/auth/domain/entities/user_entity.dart';

class FirestoreUserDataSource {
  final FirebaseFirestore _firestore;

  FirestoreUserDataSource({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Collection reference for users
  CollectionReference get _usersCollection => _firestore.collection('users');

  /// Create or update user document in Firestore
  Future<void> saveUser(UserEntity user) async {
    await _usersCollection.doc(user.uid).set(
      user.toJson(),
      SetOptions(merge: true),
    );
  }

  /// Get user by ID
  Future<UserEntity?> getUser(String uid) async {
    final doc = await _usersCollection.doc(uid).get();
    if (!doc.exists) return null;

    return UserEntity.fromJson(doc.data() as Map<String, dynamic>);
  }

  /// Delete user document
  Future<void> deleteUser(String uid) async {
    await _usersCollection.doc(uid).delete();
  }

  /// Stream of user data
  Stream<UserEntity?> getUserStream(String uid) {
    return _usersCollection.doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserEntity.fromJson(doc.data() as Map<String, dynamic>);
    });
  }
}
