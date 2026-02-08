import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  // Tanıtım sayfaları listesi
  final List<Widget> _pages = [
    Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/image5.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      padding: const EdgeInsets.all(16.0),
      child: const Text(
        'ÖĞRENMEKTE ZORLANIYOR MUSUNUZ?',
        style: TextStyle(fontSize: 20, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    ),
    Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/image10.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      padding: const EdgeInsets.all(16.0),
      child: const Text(
        'ANLAMADIĞIM HER KONUDA, ÇÖZÜM BURADA!',
        style: TextStyle(fontSize: 20, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    ),
    Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/image3.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: const Text(
        'SORULARA ANINDA CEVAP AL!',
        style: TextStyle(fontSize: 20, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    ),
  ];

  // Butona basıldığında sayfa değiştir veya giriş ekranına yönlendir
  void _nextPage(BuildContext context) async {
    if (_currentPage < _pages.length - 1) {
      _currentPage++;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Intro bir kez gösterildiyse kaydediyoruz
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasSeenIntro', true);

      // Giriş ekranına yönlendir
      Navigator.of(context, rootNavigator: true)
          .pushReplacementNamed("LogSignScreen");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        body: Stack(
          children: [
            // Sayfaları gösteren alan
            PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: _pages,
            ),
            // Sayfa göstergesi (dots)
            Positioned(
              bottom: 80,
              left: 20,
              right: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pages.length, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 12 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.white : Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
            ),
            // Next butonu
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Builder(builder: (BuildContext newContext) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.blueGrey,
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.all(16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => _nextPage(newContext),
                  child: const Text('Next'),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
