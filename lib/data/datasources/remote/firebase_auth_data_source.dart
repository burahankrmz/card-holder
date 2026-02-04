import 'package:firebase_auth/firebase_auth.dart';

abstract class FirebaseAuthSource {
  Future<UserCredential> signUpWithEmail(String email, String password);
  Future<UserCredential> signUpWithGoogle();
  Future<void> signOut();
}

class FirebaseAuthSourceImpl implements FirebaseAuthSource {
  final _auth = FirebaseAuth.instance;

  @override
  Future<UserCredential> signUpWithEmail(String email, String password) async{
    try {
      final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return credential;
    } on FirebaseAuthException catch(e) {
      throw Exception("Custom Message $e");
    } on FirebaseException catch(e) {
      throw Exception("Custom Message $e");
    }
  }

  @override
  Future<UserCredential> signUpWithGoogle() async {
    try {
      final credential = await _auth.signInWithPopup(GoogleAuthProvider());
      return credential;
    } on FirebaseAuthException catch(e) {
      throw Exception("Custom Message $e");
    } on FirebaseException catch(e) {
      throw Exception("Custom Message $e");
    }
  }

  @override
  Future<void> signOut() async{
    try {
      await _auth.signOut();
    } on FirebaseAuthException catch(e) {
      throw Exception("Custom Message $e");
    } on FirebaseException catch(e) {
      throw Exception("Custom Message $e");
    }
  }
}