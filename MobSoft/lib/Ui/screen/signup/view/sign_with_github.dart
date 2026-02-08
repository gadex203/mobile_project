import 'package:flutter/material.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> signInWithGitHub(BuildContext context) async {
  const clientId = "Ov23liHEtL8moadlEilw";
  const clientSecret = "ecac27e5e9003dcec548144342c8e8cf7b450147";

  try {
    // GitHub auth URL
    final result = await FlutterWebAuth2.authenticate(
      url:
          "https://github.com/login/oauth/authorize?client_id=$clientId&scope=read:user%20user:email",
      callbackUrlScheme: "com.example.mobsoft", // ✅ BURASI DOĞRU
    );
    print("Redirect sonucu geldi mi? → $result");

    // OAuth kodunu al
    final code = Uri.parse(result).queryParameters['code'];

    // access_token al
    final response = await http.post(
      Uri.parse("https://github.com/login/oauth/access_token"),
      headers: {'Accept': 'application/json'},
      body: {
        'client_id': clientId,
        'client_secret': clientSecret,
        'code': code!,
      },
    );

    final accessToken = json.decode(response.body)['access_token'];

    // Firebase ile giriş yap
    final AuthCredential credential =
        GithubAuthProvider.credential(accessToken);

    await FirebaseAuth.instance.signInWithCredential(credential);

    // Başarılı giriş → yönlendirme
    Navigator.pushReplacementNamed(context, "/mainscreen");
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("GitHub ile giriş başarısız: $e")),
    );
    print("GitHub login error: $e");
  }
}
