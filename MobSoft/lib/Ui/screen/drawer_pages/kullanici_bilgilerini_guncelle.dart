import 'package:flutter/material.dart';
import 'package:MobSoft/services/database_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Kullanıcı bilgilerini güncelleme sayfası
class KullaniciBilgileriniGuncelle extends StatefulWidget {
  const KullaniciBilgileriniGuncelle({super.key});

  @override
  State<KullaniciBilgileriniGuncelle> createState() =>
      _KullaniciBilgileriniGuncelleState();
}

class _KullaniciBilgileriniGuncelleState
    extends State<KullaniciBilgileriniGuncelle> {
  final _formKey = GlobalKey<FormState>();
  int? yas;
  String okul = '';
  String sehir = '';
  String hakkinda = '';

  @override
  void initState() {
    super.initState();
    _loadKullaniciVerileri(); // Sayfa açılır açılmaz Supabase + local SQLite'tan verileri çek
  }

  Future<void> _loadKullaniciVerileri() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = prefs.getString('uid');

    if (uid != null) {
      try {
        // Supabase'ten verileri çek
        final response = await Supabase.instance.client
            .from('kullanicilar')
            .select()
            .eq('uid', uid)
            .single();

        setState(() {
          yas = response['yas'];
          okul = response['okul'] ?? '';
          sehir = response['sehir'] ?? '';
          hakkinda = response['hakkinda'] ?? '';
        });

        // Verileri SQLite'a da kaydet (offline destek)
        await DatabaseHelper().insertOrUpdateProfil({
          'uid': uid,
          'yas': response['yas'],
          'okul': response['okul'],
          'sehir': response['sehir'],
          'hakkinda': response['hakkinda'],
          'guncellendi_at': response['guncellendi_at'],
        });
      } catch (e) {
        debugPrint("Profil verisi alınırken hata oluştu: $e");

        // Supabase başarısızsa local SQLite'tan oku
        final localData = await DatabaseHelper().getProfil(uid);
        if (localData != null) {
          setState(() {
            yas = localData['yas'];
            okul = localData['okul'] ?? '';
            sehir = localData['sehir'] ?? '';
            hakkinda = localData['hakkinda'] ?? '';
          });
        }
      }
    }
  }

  Future<void> _kaydet() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final prefs = await SharedPreferences.getInstance();
      final uid = prefs.getString('uid');
      final now = DateTime.now().toIso8601String(); // Güncellenme zamanı

      try {
        // Supabase'te güncelle
        await Supabase.instance.client.from('kullanicilar').update({
          'yas': yas,
          'okul': okul,
          'sehir': sehir,
          'hakkinda': hakkinda,
          'guncellendi_at': now,
        }).eq('uid', uid);

        // SQLite'ta da güncelle
        await DatabaseHelper().insertOrUpdateProfil({
          'uid': uid,
          'yas': yas,
          'okul': okul,
          'sehir': sehir,
          'hakkinda': hakkinda,
          'guncellendi_at': now,
        });

        // Başarılı geri bildirim
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Bilgiler başarıyla güncellendi ✅")),
        );
        Navigator.pop(context);
      } catch (e) {
        // Hata durumunda uyarı
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Hata"),
            content: Text("Güncelleme başarısız: ${e.toString()}"),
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C2C2C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C2C2C),
        title: const Text("Bilgileri Güncelle",
            style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Form alanları
              TextFormField(
                initialValue: yas?.toString(),
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Yaş",
                  labelStyle: TextStyle(color: Colors.white),
                ),
                onSaved: (value) => yas = int.tryParse(value ?? ''),
              ),
              TextFormField(
                initialValue: okul,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Okul",
                  labelStyle: TextStyle(color: Colors.white),
                ),
                onSaved: (value) => okul = value ?? '',
              ),
              TextFormField(
                initialValue: sehir,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Şehir",
                  labelStyle: TextStyle(color: Colors.white),
                ),
                onSaved: (value) => sehir = value ?? '',
              ),
              TextFormField(
                initialValue: hakkinda,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Hakkında",
                  labelStyle: TextStyle(color: Colors.white),
                ),
                onSaved: (value) => hakkinda = value ?? '',
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _kaydet,
                child: const Text("Kaydet"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
