import 'package:chatting_app/core/params/params.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract interface class FirebaseAuthInterface {
  Future<UserCredential> signInWithGoogle();
  Future<UserCredential> signInWithGitHub();
  Future<UserCredential> signInWithFacebook();
  Future<UserCredential> signInWithEmailAndPassword({
    required SignInParams params,
  });
  Future<UserCredential> signUpWithCredentials({required SignUpParams params});
   Future<void> signOut();
}

class FirebaseAuthImp implements FirebaseAuthInterface {

  final FirebaseAuth _firebaseAuth;

  FirebaseAuthImp({required FirebaseAuth firebaseAuth})
    : _firebaseAuth = firebaseAuth;

  @override
  Future<UserCredential> signInWithFacebook() async {
    // Trigger the sign-in flow
    final LoginResult loginResult = await FacebookAuth.instance.login();

    if (loginResult.status != LoginStatus.success) {
      throw Exception('Facebook login failed: ${loginResult.status}');
    }

    final AccessToken? accessToken = loginResult.accessToken;
    if (accessToken == null) {
      throw Exception('Access token not obtained');
    }
    // Create a credential from the access token
    final String tokenString = accessToken.tokenString;

    final OAuthCredential facebookAuthCredential =
        FacebookAuthProvider.credential(tokenString);

    // Once signed in, return the UserCredential
    return _firebaseAuth.signInWithCredential(facebookAuthCredential);
  }

  @override
  Future<UserCredential> signInWithGitHub() async {
    // Create a new provider
    GithubAuthProvider githubProvider = GithubAuthProvider();

    return await _firebaseAuth.signInWithProvider(githubProvider);
  }

  @override
  Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount googleUser = await GoogleSignIn.instance
        .authenticate();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Once signed in, return the UserCredential
    return await _firebaseAuth.signInWithCredential(credential);
  }

  @override
  Future<UserCredential> signInWithEmailAndPassword({
    required SignInParams params,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
    return credential;
  }

  @override
  Future<UserCredential> signUpWithCredentials({
    required SignUpParams params,
  }) async {
    return _firebaseAuth.createUserWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
  
  @override
  Future<void> signOut() async{
     await _firebaseAuth.signOut();
  }
}
