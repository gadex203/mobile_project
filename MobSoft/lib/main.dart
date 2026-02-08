import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:MobSoft/Ui/screen/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'firebase_options.dart';
import 'package:MobSoft/Ui/screen/chat/chat_screen.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/about_us_screen.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/profile_screen.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/settings_screen.dart';
import 'package:MobSoft/Ui/screen/log_sign/log_sign_screen.dart';
import 'package:MobSoft/Ui/screen/login/view/login_screen.dart';
import 'package:MobSoft/Ui/screen/main/main_screen.dart';
import 'package:MobSoft/Ui/screen/signup/view/sign_up_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ✅ Supabase başlatılıyor
  await Supabase.initialize(
    url: 'https://oocotggztvewinosihqj.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9vY290Z2d6dHZld2lub3NpaHFqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDg2OTMyMjcsImV4cCI6MjA2NDI2OTIyN30.NMDmbcpx1ZIbXweqoHhafsxT8xco3bqpPdpwYbO1z1Y',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // ✅ Buradan yönlendirme yapılacak
      routes: {
        "LogSignScreen": (context) => const LogSignScreen(),
        "/loginscreen": (context) => const LoginScreen(),
        "/signupscreen": (context) => const SignUpScreen(),
        "/chat_screen": (context) => const ChatScreen(sessionTitle: ''),
        "/mainscreen": (context) => MainScreen(),
        "/settings_screen": (context) => const SettingsScreen(),
        "/profile_screen": (context) => const ProfileScreen(),
        "/about_us_screen": (context) => const AboutUsScreen(),
      },
    );
  }
}
