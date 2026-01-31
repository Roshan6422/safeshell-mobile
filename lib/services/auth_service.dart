import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _auth = firebaseAuth ?? FirebaseAuth.instance,
        _google = googleSignIn ?? GoogleSignIn();

  final FirebaseAuth _auth;
  final GoogleSignIn _google;

  // ---------- basics ----------
  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  // ---------- email/password ----------
  Future<UserCredential> signInEmail(String email, String pass) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: pass,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    }
  }

  Future<UserCredential> registerEmail(String email, String pass) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: pass,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    }
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    }
  }

  // ---------- google ----------
  Future<UserCredential> signInWithGoogle() async {
    try {
      // 1) interactive google sign-in
      final googleUser = await _google.signIn();
      if (googleUser == null) {
        throw Exception('Google sign-in cancelled');
      }

      // 2) obtain auth details
      final googleAuth = await googleUser.authentication;
      if (googleAuth.idToken == null) {
        throw Exception('Google sign-in failed: missing idToken');
      }

      // 3) firebase credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 4) login to firebase
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    } catch (e) {
      // other errors (network, config, cancelled)
      rethrow;
    }
  }

  // ---------- sign out ----------
  Future<void> signOut() async {
    try {
      // Google signout (ignore failures)
      try {
        await _google.signOut();
      } catch (_) {}
      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      throw Exception(_friendlyAuthError(e));
    }
  }

  // ---------- helper ----------
  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'This user account is disabled.';
      case 'user-not-found':
        return 'No account found for this email.';
      case 'wrong-password':
        return 'Wrong password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password is too weak. Try a stronger one.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      case 'too-many-requests':
        return 'Too many attempts. Try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled in Firebase.';
      default:
        return e.message ?? 'Authentication error (${e.code}).';
    }
  }
}
