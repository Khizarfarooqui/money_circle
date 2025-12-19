import 'package:firebase_auth/firebase_auth.dart'
    show FirebaseAuth, FirebaseAuthException, OAuthProvider;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:money_circle/utils/extensions/string_extensions.dart';

import 'package:sign_in_with_apple/sign_in_with_apple.dart'
    show AppleIDAuthorizationScopes, SignInWithApple;

import '../utils/frequent_functions.dart';

class SocialLoginServices {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  Future<String?> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account != null) {
        final GoogleSignInAuthentication auth = await account.authentication;
        if (auth.accessToken.isNullOrEmptyNot()) {
          final accessToken = auth.accessToken!;
          _googleSignIn.signOut();
          return accessToken;
        } else {
          "Something went wrong while logging in".showErrorToast();
        }
      }
    } catch (error) {
      debugPrint('Google login failed: $error');
    }

    return null;
  }

  onGoogleButtonClick() async {
    try {
      GoogleSignInAccount? account;
      if (await _googleSignIn.isSignedIn()) {
        // account = googleSignIn.currentUser;
        await _googleSignIn.signOut();
        account = await _googleSignIn.signIn();
      } else {
        account = await _googleSignIn.signIn();
      }
      if (account != null) {
        debugPrint(account.email);
        debugPrint(account.displayName);
        debugPrint(account.photoUrl);
        debugPrint(account.id);

        //Api Call
        // _socialLogin(
        //   name: account.displayName,
        //   email: account.email,
        //   googleId: account.id,
        //   isGoogleLogin: true,
        // );
      } else {
        _googleSignIn.signOut();
      }
    } catch (error) {
      // log(error.toString());
      // log('error found');
      // _errorMessageController.sink.add("Google Login failed");
      "Google Login failed".showErrorToast();
      debugPrint(error.toString());
    }
  }

  //if anything goes wrong, toast will appear with error message
  Future<String?> loginWithApple() async {
    try {
      // To prevent replay attacks with the credential returned from Apple, we
      // include a nonce in the credential request. When signing in with
      // Firebase, the nonce in the id token returned by Apple, is expected to
      // match the sha256 hash of `rawNonce`.
      final rawNonce = FrequentFunctions.getInstance().generateNonce();
      final nonce = FrequentFunctions.getInstance().sha256ofString(rawNonce);

      // Request credential for the currently signed in Apple account.
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      // Create an `OAuthCredential` from the credential returned by Apple.
      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
        rawNonce: rawNonce,
      );

      // Sign in the user with Firebase. If the nonce we generated earlier does
      // not match the nonce in `appleCredential.identityToken`, sign in will fail.
      var currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await FirebaseAuth.instance.signOut();
      }

      final credential =
          await FirebaseAuth.instance.signInWithCredential(oauthCredential);

      final idToken = await credential.user!.getIdToken();

      if (idToken == null) {
        throw FirebaseAuthException(message: "Apple login failed", code: '400');
      }
      return idToken;
    } on FirebaseAuthException catch (e) {
      debugPrint("FirebaseAuthException: ${e.message}");
      // ("Apple Login failed").showErrorToast();
    } catch (e) {
      debugPrint("loginWithApple Exception: $e");
      // ("Apple Login failed").showErrorToast();
    }

    return null;
  }

  onAppleButtonClick() async {
    final rawNonce = FrequentFunctions.getInstance().generateNonce();
    final nonce = FrequentFunctions.getInstance().sha256ofString(rawNonce);

    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: nonce,
    );

    final oauthCredential = OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      rawNonce: rawNonce,
      accessToken: appleCredential.authorizationCode,
    );

    var currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }
    try {
      final credential = await FirebaseAuth.instance.signInWithCredential(
        oauthCredential,
      );
      debugPrint(credential.user!.email);
      debugPrint(credential.user!.displayName);
      debugPrint(credential.user!.uid);
      // _socialLogin(
      //   name: credential.user!.displayName.isNullOrEmpty()
      //       ? credential.user!.email!.split("@").first
      //       : credential.user!.displayName,
      //   isGoogleLogin: false,
      //   email: credential.user!.email,
      //   appleId: credential.user!.uid,
      // );
    } on FirebaseAuthException catch (e) {
      debugPrint(e.message);
      // _errorMessageController.sink.add("Apple Login failed");
      "Apple Login failed".showErrorToast();
    }
  }
}
