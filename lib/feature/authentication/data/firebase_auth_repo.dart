/*

CURRENT REPO FOR AUTH - FIREBASE AUTHENTICATION

*/

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/core/utils/firebase_auth_error_handler.dart';
import '../domain/entities/app_user.dart';
import '../domain/repos/auth_repo.dart';

class FirebaseAuthRepo implements AuthRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  final FirebaseFirestore _firestoreInstance = FirebaseFirestore.instance;

  /// REGISTER USER
  @override
  Future<AppUser?> registerWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      // create firebase user
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      //create user
      AppUser user = AppUser(
        id: userCredential.user!.uid,
        email: email,
        name: name,
        role: UserRole.learner,
      );

      //create firestore user
      await createUserInFirestore(user);

      //return user
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.code, getAuthErrorMessage(e.code));
    } catch (e) {
      throw AuthException('unknown', e.toString());
    }
  }

  /// Create a user in Firestore
  Future<void> createUserInFirestore(AppUser user) async {
    try {
      final userRef = _firestoreInstance.collection('users').doc(user.id);
      final data = await userRef.get();
      if (data.exists) {
        throw AuthException(
          'user-already-exist',
          'User already exists cannot create.',
        );
      }
      await userRef.set({
        'email': user.email,
        'name': user.name,
        'timestamp': Timestamp.now(),
      });
    } catch (e) {
      throw Exception(e);
    }
  }

  /// DELETE USER
  @override
  Future<void> deleteAccount() async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;

      if (firebaseUser == null) {
        throw Exception('Not logged in');
      }

      await firebaseUser.delete();

      await logout();
    } catch (e) {
      throw Exception(e);
    }
  }

  ///GOOGLE SIGN IN

  ///GET CURRENT USER
  @override
  Future<AppUser?> getCurrentUser() async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;

      if (firebaseUser == null) {
        return null;
      }
      return getUserInFirestore(firebaseUser);
    } catch (e) {
      throw Exception(e);
    }
  }

  /// LOGIN USER
  @override
  Future<AppUser?> loginWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      final AppUser? appUser = await getUserInFirestore(userCredential.user!);

      if (appUser != null) {
        return appUser;
      } else {
        throw AuthException(
          'user-not-found',
          'User record not found in Firestore',
        );
      }
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.code, getAuthErrorMessage(e.code));
    } catch (e) {
      throw AuthException('unknown', e.toString());
    }
  }

  Future<AppUser?> getUserInFirestore(User user) async {
    try {
      final userRef = await _firestoreInstance
          .collection('users')
          .doc(user.uid)
          .get();

      if (userRef.exists) {
        final Map<String, dynamic>? data = userRef.data();
        if (data != null) {
          final appUser = AppUser.fromJson(data, user.uid);
          return appUser;
        }
      }
      return null;
    } catch (e) {
      throw Exception(e);
    }
  }

  /// LOGOUT USER
  @override
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception(e);
    }
  }

  /// SEND RESET PASSWORD EMAIL
  @override
  Future<String> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return 'Reset email sent.';
    } catch (e) {
      throw Exception(e);
    }
  }
}
