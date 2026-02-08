import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../product/widgets/custom_drawer.dart';

class HesapBilgileri extends StatefulWidget {
  const HesapBilgileri({Key? key}) : super(key: key);

  @override
  State<HesapBilgileri> createState() => _HesapBilgileriState();
}

class _HesapBilgileriState extends State<HesapBilgileri> {
  String fullName = 'Ad Soyad';
  String email = 'example@mail.com';
  int? yas;
  String okul = 'Bilinmiyor';
  String sehir = 'Bilinmiyor';
  String hakkinda = '—';
  String guncellendi = '—';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // SharedPreferences'tan UID'yi alıp Supabase üzerinden kullanıcı bilgilerini çekiyoruz.

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = prefs.getString('uid');

    if (uid != null) {
      try {
        final response = await Supabase.instance.client
            .from('kullanicilar')
            .select('ad, soyad, email, yas, okul, sehir, hakkinda, guncellendi_at')
            .eq('uid', uid)
            .single();

        setState(() {
          fullName = '${response['ad']} ${response['soyad']}';
          email = response['email'];
          yas = response['yas'];
          okul = response['okul'] ?? '—';
          sehir = response['sehir'] ?? '—';
          hakkinda = response['hakkinda'] ?? '—';
          guncellendi = response['guncellendi_at']?.toString().split('.')[0] ?? '—';
        });
      } catch (e) {
        debugPrint('Kullanıcı verisi alınırken hata oluştu: $e');
      }
    }
  }

  Widget buildInfoTile(String title, String value) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C2C2C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C2C2C),
        automaticallyImplyLeading: true,
        title: const Text(
          'Profil',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.purpleAccent,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              fullName,
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          Center(
            child: Text(
              email,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          const SizedBox(height: 30),
          const Divider(color: Colors.white38),
          buildInfoTile("Yaş", yas?.toString() ?? '—'),
          buildInfoTile("Okul", okul),
          buildInfoTile("Şehir", sehir),
          buildInfoTile("Hakkında", hakkinda),
          buildInfoTile("Güncellenme Tarihi", guncellendi),
        ],
      ),
    );
  }
}
