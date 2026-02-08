import 'package:flutter/material.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/bildirimler.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/hesap_bilgileri.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/sifre_degistir.dart';
import 'package:MobSoft/Ui/screen/drawer_pages/kullanici_bilgilerini_guncelle.dart';
import 'package:MobSoft/product/widgets/base_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String fullName = 'Yükleniyor...';
  String email = '';

  @override
  void initState() {
    super.initState();
    _loadProfileData(); // Sayfa ilk açıldığında kullanıcı bilgilerini yükle
  }

  // Supabase'ten kullanıcı bilgilerini çeker
  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = prefs.getString('uid');

    if (uid == null) return;

    try {
      final response = await Supabase.instance.client
          .from('kullanicilar')
          .select()
          .eq('uid', uid)
          .single();

      setState(() {
        fullName = '${response['ad']} ${response['soyad']}';
        email = response['email'];
      });
    } catch (e) {
      debugPrint("Profil verisi alınırken hata oluştu: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Profil',
      content: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Kullanıcı profil fotoğrafı
            const CircleAvatar(
              radius: 50,
              foregroundImage: NetworkImage(
                'https://img.freepik.com/vector-gratis/establecimiento-circulos-usuarios_78370-4704.jpg',
              ),
            ),
            const SizedBox(height: 16),
            // Ad Soyad gösterimi
            Text(
              fullName,
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),
            const SizedBox(height: 4),
            // E-posta gösterimi
            Text(
              email,
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            // Menü seçenekleri
            ProfileMenuItem(
              icon: Icons.person,
              title: 'Hesap Bilgileri',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const HesapBilgileri()),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.notifications,
              title: 'Bildirimler',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Bildirimler()),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.edit,
              title: 'Kullanıcı Bilgilerini Güncelle',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const KullaniciBilgileriniGuncelle(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.lock,
              title: 'Şifre Değiştir',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SifreDegistir()),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.logout,
              title: 'Çıkış Yap',
              onTap: () {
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
                            // UID'yi temizle, kullanıcı çıkış yapmış olur
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('uid');

                            Navigator.of(context).pop(); // Dialogu kapat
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
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Profil ekranındaki her menü kartı için bileşen
class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black45,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        onTap: onTap,
      ),
    );
  }
}
