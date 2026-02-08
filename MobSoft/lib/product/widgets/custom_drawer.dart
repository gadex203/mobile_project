import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

void _defaultReturnTask(String? task) {} // ← Dışarı aldık

class CustomDrawer extends StatefulWidget {
  final Function(String?) onReturnTask;

  const CustomDrawer({
    super.key,
    this.onReturnTask = _defaultReturnTask, // ← Default parametre burada
  });

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  String? logoUrl;

  @override
  void initState() {
    super.initState();
    fetchLogoUrl();
  }

  Future<void> fetchLogoUrl() async {
    try {
      final String response = await rootBundle.loadString('assets/logo.json');
      final data = json.decode(response);
      setState(() {
        logoUrl = data['logoUrl'];
      });
    } catch (e) {
      print('Logo yüklenemedi: $e');
    }
  }

  void _navigate(BuildContext context, String route) {
    Navigator.pop(context);
    if (ModalRoute.of(context)?.settings.name != route) {
      Navigator.pushReplacementNamed(context, route);
    }
  }

  void _logout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Çıkış'),
          content: const Text('Çıkmak istediğinize emin misiniz?'),
          actions: [
            TextButton(
              child: const Text('İptal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Evet'),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.remove('uid');

                Navigator.of(context).pop(); // dialogu kapat
                Navigator.of(context).pushNamedAndRemoveUntil(
                  'LogSignScreen',
                  (route) => false,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Çıkış yapıldı!')),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.black87,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (logoUrl != null)
                  Image.network(
                    logoUrl!,
                    height: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        color: Colors.white54,
                        size: 60,
                      );
                    },
                  )
                else
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                const SizedBox(height: 10),
                const Text(
                  'Mobil Proje',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Ana Sayfa'),
            onTap: () => _navigate(context, '/mainscreen'),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profil'),
            onTap: () => _navigate(context, '/profile_screen'),
          ),
          ListTile(
            leading: const Icon(Icons.chat),
            title: const Text('Sohbet'),
            onTap: () async {
              Navigator.pop(context);
              final result = await Navigator.pushNamed(
                context,
                '/chat_screen',
                arguments: {'showDrawer': true},
              );
              if (result != null && result is String) {
                widget.onReturnTask(result);
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Hakkımızda'),
            onTap: () => _navigate(context, '/about_us_screen'),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Ayarlar'),
            onTap: () => _navigate(context, '/settings_screen'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Çıkış'),
            onTap: () => _logout(context),
          ),
        ],
      ),
    );
  }
}
