import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Firebase Authentication wrapper for Google Sign-In.
class AuthService {
  /// Signs in with Google and returns the Firebase [User].
  Future<User?> signInWithGoogle() async {
    await GoogleSignIn.instance.initialize();

    final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();

    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final UserCredential result =
        await FirebaseAuth.instance.signInWithCredential(credential);

    return result.user;
  }

  /// Signs out from Google and Firebase.
  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();
  }

  /// Currently signed-in Firebase user, or null.
  User? get currentUser => FirebaseAuth.instance.currentUser;
}
