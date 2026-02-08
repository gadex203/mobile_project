import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

Future<void> signInWithGoogle(BuildContext context) async {
  try {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      // Kullanıcı iptal etti
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Google giriş işlemi iptal edildi.")),
      );
      return;
    }

    final GoogleSignInAuthentication googleAuth =
    await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    await FirebaseAuth.instance.signInWithCredential(credential);

    // Başarılı giriş, ana sayfaya yönlendir
    Navigator.pushReplacementNamed(context, "/mainscreen");
  } catch (e) {
    // Hata varsa hem konsola bas hem kullanıcıya göster
    print("Google ile giriş sırasında hata: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Giriş sırasında hata oluştu: $e")),
    );
  }
}