import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:MobSoft/product/extension/context_extesion.dart';
import 'package:MobSoft/product/widgets/custom_elevated_button.dart';
import 'package:MobSoft/product/widgets/custom_text_field.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:MobSoft/Ui/screen/signup/view/sign_with_github.dart';
import 'package:MobSoft/Ui/screen/signup/view/sign_with_google.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late String fullName, email, password;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final FirebaseAuth auth = FirebaseAuth.instance;
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C2C2C),
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          backButton(context),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.dynamicWidth(0.035),
                vertical: context.dynamicHeight(0.035),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: context.dynamicHeight(0.03),
                  horizontal: context.dynamicWidth(0.1),
                ),
                decoration: BoxDecoration(
                  color: Colors.white60,
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Yeni Hesap Oluştur",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.dynamicHeight(0.04)),
                      nameTextField(),
                      SizedBox(height: context.dynamicHeight(0.02)),
                      emailTextField(),
                      SizedBox(height: context.dynamicHeight(0.02)),
                      passwordTextField(),
                      SizedBox(height: context.dynamicHeight(0.04)),
                      signUpButton(),
                      signInButton(context),
                      CustomElevatedButton(
                        onPressed: () => signInWithGoogle(context),
                        textButton: "Google ile Giriş Yap",
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.05),
                      CustomElevatedButton(
                        onPressed: () => signInWithGitHub(context),
                        textButton: "Github ile Giriş Yap",
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Positioned backButton(BuildContext context) {
    return Positioned(
      top: 16,
      left: 16,
      child: CircleAvatar(
        backgroundColor: Colors.grey[200],
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  CustomTextField nameTextField() {
    return CustomTextField(
      labelText: "Ad-Soyad",
      prefixIcon: const Icon(Icons.person),
      onSaved: (value) => fullName = value!,
      validator: (value) => value!.isEmpty ? "Ad boş olamaz" : null,
      keyboardType: TextInputType.name,
    );
  }

  CustomTextField emailTextField() {
    return CustomTextField(
      labelText: "E-posta",
      prefixIcon: const Icon(Icons.email),
      keyboardType: TextInputType.emailAddress,
      onSaved: (value) => email = value!,
      validator: (value) => value!.isEmpty ? "E-posta boş olamaz" : null,
    );
  }

  CustomTextField passwordTextField() {
    return CustomTextField(
      labelText: "Şifre",
      prefixIcon: const Icon(Icons.lock),
      obscureText: !isPasswordVisible,
      suffixIcon: IconButton(
        icon: Icon(
          isPasswordVisible ? Icons.visibility : Icons.visibility_off,
        ),
        onPressed: () {
          setState(() {
            isPasswordVisible = !isPasswordVisible;
          });
        },
      ),
      onSaved: (value) => password = value!,
      validator: (value) {
        if (value!.isEmpty) {
          return "Şifre boş olamaz";
        } else if (value.length < 6) {
          return "Şifre en az 6 karakter olmalı";
        }
        return null;
      },
      keyboardType: TextInputType.visiblePassword,
    );
  }

  CustomElevatedButton signUpButton() {
    return CustomElevatedButton(
      onPressed: () async {
        if (formKey.currentState!.validate()) {
          formKey.currentState!.save();
          try {
            UserCredential userResult =
                await auth.createUserWithEmailAndPassword(
              email: email,
              password: password,
            );

            final user = userResult.user;
            if (user != null) {
              // Ad ve soyadı ayır
              final names = fullName.trim().split(" ");
              final firstName = names.first;
              final lastName =
                  names.length > 1 ? names.sublist(1).join(" ") : "";

              // ✅ Supabase'e kayıt
              await Supabase.instance.client.from('kullanicilar').insert({
                'uid': user.uid,
                'email': email,
                'ad': firstName,
                'soyad': lastName,
                'created_at': DateTime.now().toIso8601String(),
              });

              // ✅ SharedPreferences kaydet (Local Storage)
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('uid', user.uid);
              await prefs.setString('email', email);
              await prefs.setString('ad', firstName);
              await prefs.setString('soyad', lastName);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Hoşgeldin $firstName 👋")),
              );

              Navigator.pushReplacementNamed(context, "/loginscreen");
            }
          } catch (e) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Error"),
                content: Text("Kayıt başarısız: ${e.toString()}"),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Tamam"),
                  ),
                ],
              ),
            );
          }
        }
      },
      textButton: "Üye Ol",
    );
  }

  TextButton signInButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text(
        "Zaten hesabınız var mı? Giriş Yap",
        style: TextStyle(decoration: TextDecoration.underline),
      ),
    );
  }
}
