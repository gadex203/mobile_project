import 'package:flutter/material.dart';

import '../../../product/widgets/custom_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Bildirimlerin açık olup olmadığını tutar
  bool _notificationsEnabled = true;

  // Ses seviyesi değeri (0.0 - 1.0 arası)
  double _volume = 0.5;

  // Seçilen dil
  String _language = 'Türkçe';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.black),
        automaticallyImplyLeading: true, // Geri butonunu otomatik ekler
      ),
      drawer: CustomDrawer(), // Özel çekmece menüsü (navigasyon)
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Bildirim aç/kapa seçeneği
          SwitchListTile(
            title: const Text('Bildirimleri Aç'),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            secondary: const Icon(Icons.notifications),
          ),
          const Divider(),

          // Ses seviyesi ayarı (slider ile)
          ListTile(
            title: const Text('Ses Seviyesi'),
            subtitle: Slider(
              value: _volume,
              min: 0,
              max: 1,
              divisions: 10,
              label: '${(_volume * 100).round()}%',
              onChanged: (value) {
                setState(() {
                  _volume = value;
                });
              },
            ),
            leading: const Icon(Icons.volume_up),
          ),
          const Divider(),

          // Dil seçimi (dropdown menü ile)
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Dil Seçimi'),
            trailing: DropdownButton<String>(
              value: _language,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _language = newValue;
                  });
                }
              },
              items: <String>['Türkçe', 'İngilizce', 'Almanca']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
