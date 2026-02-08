import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:MobSoft/Ui/screen/app/main_app.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkFirstLaunch();
  }

  Future<void> _checkFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSeenIntro = prefs.getBool('hasSeenIntro') ?? false;
    final uid = prefs.getString('uid');

    if (!hasSeenIntro) {
      // İlk kez açılıyor → tanıtım turuna git
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainApp()),
      );
    } else if (uid != null && uid.isNotEmpty) {
      // UID varsa → direkt MainScreen
      Navigator.pushReplacementNamed(context, "/mainscreen");
    } else {
      // UID yok → giriş/kayıt ekranına
      Navigator.pushReplacementNamed(context, "LogSignScreen");
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(), // Bekleme ekranı
      ),
    );
  }
}
