# 🧠 Eğitim Koçu - Yapay Zeka Destekli Eğitim Platformu

## 📌 Proje Hakkında

Bu projede, eğitim kategorisinde genç yaş grubundaki kullanıcıların yanlış düşünce yapılarını tespit eden ve geliştirmeye yönelik bir yapay zeka koçluk sistemi geliştirdik.

Yapay zeka destekli bu platform, kullanıcıların sorulara yaklaşım biçimini analiz ederek, sadece cevap sunmakla kalmaz; yanlış düşüncelerin temel sebeplerini ortaya koyar ve doğru düşünme yolları sunar.

## 🚀 Özellikler

- 🧠 Yapay Zeka Destekli Çözüm ve Analiz:  
  Kullanıcının yazdığı soruyu ve problemi analiz ederek hatalı yaklaşımları tespit eder, kullanıcıyı doğru yönlendirir.

- 🧑‍🏫 Koçluk Desteği:  
  Soru sorma şekli ve düşünce yapısı analiz edilerek kişiye özel rehberlik sağlanır.

- ✍ İki Metin Kutulu Sistem:  
  Kullanıcı bir kutuda sorusunu, diğerinde anlamadığı noktayı belirtir. Yapay zeka bu bilgilerle özelleştirilmiş yanıtlar verir.

- 🗃 Sohbet Kaydı:  
  Yapay zeka ile yapılan tüm konuşmalar kaydedilir. Kullanıcı geçmiş analizlerine geri dönebilir.


## 🧑‍💻 Kullanılan Teknolojiler

- Flutter  
- Python (FastAPI)
- WebSocket Protokolü
- Firebase
- Supabase  

## ⚙ Kurulum ve Çalıştırma

### 1. Gereksinimleri Karşılayın
Flutter için: [Flutter Kurulum Kılavuzu](https://docs.flutter.dev/get-started/install)  
Python ortamında FastAPI kurmak için:

bash
pip install fastapi
pip install uvicorn


### 2. Projeyi Klonlayın

bash
git clone https://github.com/ZakirDmrl/Mobil_Proje/mobil_proje
cd mobil_proje


### 3. Backend Sunucusunu Başlatın

bash
cd backend
uvicorn main:app --reload --host 0.0.0.0 --port 8000


### 4. Flutter Uygulamasını Çalıştırın

bash
cd MobSoft
flutter pub get
flutter run



## 📱 Uygulama Sayfaları ve Görevleri




- Giriş Sayfası:  
  Kullanıcının e-posta ve şifresiyle giriş yapmasını sağlar. Giriş bilgileri doğrulandıktan sonra ana sayfaya yönlendirilir.

![giriş sayfası](https://github.com/user-attachments/assets/85a8b4cc-afb1-4e2a-8120-734bd1651bc2)
  
- Üye ol Sayfası:  
  Kullanıcının Ad-Soyad, e-posta ve şifre bilgileriyle yeni hesap oluşturmalarını sağlar.
- Ana Sayfa:  
  Kullanıcının önceki sohbetlerini görebildiği ve yeni analiz başlatabileceği merkezî ekran. Yapay zeka destekli rehberlik bu sayfada başlar. Kullanıcının daha önce yaptığı tüm koçluk görüşmelerini listeler. Eski analizleri tekrar inceleyerek gelişim sağlanabilir.
- Profil Sayfası:  
 Hesap bilgileri, Bildirimler gibi bilgiler gösterilir. Şifre değiştirme ve çıkış yapma de bu sayfada yer alır.

![profil](https://github.com/user-attachments/assets/14ebe6a5-5286-430e-93d8-4481dd167f7d)

- Kullanıcı Bilgilerini Güncelleme Sayfası:
    Kullanıcının Yaş, Okul, Şehir ve Hakkında bilgierini alarak Supabase, Shared Preferences ve SQLite'a kaydedildiği sayfa.

![profil güncelle](https://github.com/user-attachments/assets/73f31b1a-44cb-467a-8d09-39e1e46e5e60)

- Chat Sayfası:  
  Kullanıcı, çözmekte zorlandığı soruyu ve anlamadığı kısmı iki ayrı metin kutusuna yazar. Bu bilgilerle yapay zeka kişiselleştirilmiş analiz sunar. Daha sonra ise Kaytet butonu ile konuşmayı kaydedebilir.
  
![chat_screen](https://github.com/user-attachments/assets/d1a579a5-6727-422e-b0db-81c3b7e62f3e)

- Daha sonra Chat Screen'de yapılan işlem sonucunda elde edilen tast, content ve responce bilgileri firebasee ve supabase e aktarılır.

![firebase](https://github.com/user-attachments/assets/36e78421-38cf-49d3-bc25-18189d6a1078)

![supabase](https://github.com/user-attachments/assets/0ac40f21-1b61-49c8-b48a-61122ae3e3ef)

- Hakkında Sayfası:
 Proje hakkında bilgi verildiği sayfadır.
- Ayarlar Sayfası:
 Bildirim aç, Ses seviyesi ve Dil seçimi ayarlarının yapıldığı sayfadır.
- Drawer Menü:  
  Uygulamanın yan menüsüdür. logoyu içerir ve sayfalar arasında geçiş yapılmasını sağlar.

## 🧪 Kullanım

Uygulama açıldığında kullanıcıyı iki metin kutusu karşılar:

- Soru Metin Kutusu: Kullanıcı burada çözmek istediği soruyu yazar.  
- Sorun Metin Kutusu: Anlamadığı, takıldığı veya çözüme ulaşamadığı detayları belirtir.

Yapay zeka bu bilgilerle derinlemesine analiz yapar ve kişiye özel koçluk sağlar. Ayrıca tüm sohbetler kaydedilerek kullanıcının geçmiş hatalarını incelemesi sağlanır.

## 🧬 Teknik Detaylar

### 🎓 Yapay Zeka Koçluk Mekanizması

Model, kullanıcının hatalı düşünce yapısını analiz ederek düzeltme ve farkındalık kazandırma amacıyla çalışır. Kullanıcıya yalnızca "doğru cevabı" değil, doğru düşünce sistematiğini öğretmeye odaklanır.

### ⚙ Teknik Sorunlar ve Çözümler

- WebSocket ile Canlı Geri Bildirim: WebSocket sayesinde sorulara gerçek zamanlı analiz ve cevap dönülmektedir.

##  Drawer Menüdeki Logo API Bilgisi

- *API Adresi:* https://upload.wikimedia.org/wikipedia/commons/d/dd/Izulogoyuvarlak.png
- *Veri Tipi:* JSON dosyası, logoUrl anahtarı ile logo URL'sini içerir.
- *Kullanım Amacı:* Uygulamanın Drawer menüsünde dinamik olarak logo görüntülemek için kullanılır.
- *Yükleme Süreci:* Uygulama başlatıldığında, fetchLogoUrl fonksiyonu bu JSON dosyasını okuyarak logo URL'sini alır ve ekranda gösterir.

![logo_url](https://github.com/user-attachments/assets/76f47ec8-e368-4dd0-91e9-466104cfa768)
  
![logo_fetch](https://github.com/user-attachments/assets/e8a5d190-c8d5-4360-92aa-3184270af565)

## 🔐 Giriş Bilgilerinin Saklanması

- Giriş sonrası bilgiler SecureStorage ile şifreli olarak saklanır.  
- Oturum yönetimi SharedPreferences ile sağlanır.  
- Şifreler açık olarak tutulmaz; base64 encode ve tercihen hash algoritması ile korunur.

## 👥 Katkıda Bulunanlar

### 👨‍💻 Burak CAN — Backend Geliştirici

- API Uç Noktaları ve İşlemleri (`main.dart`)
- Kimlik Doğrulama Servisleri (`auth_service.dart`)
- Yerel Depolama Servisleri (`local_storage_service.dart`)
- Veritabanı Yardımcı İşlemleri (`database_helper.dart`)
- WebSocket Uygulaması
- Yapay Zeka Entegrasyonu
- FastAPI Backend Mimarisi

---

### 💻 Muhammed Zakir DEMİREL — Frontend Geliştirici

- Giriş Ekranı (`login_screen.dart`)
- Kayıt Ekranı (`sign_up_screen.dart`)
- GitHub ile Giriş (`sign_with_github.dart`)
- Google ile Giriş (`sign_with_google.dart`)
- Ana Ekran (`main_screen.dart`)
- Sohbet Ekranı (`chat_screen.dart`)
- Hakkında Ekranı (`about_us_screen.dart`)
- Profil Ekranı (`profile_screen.dart`)
- Ayarlar Ekranı (`settings_screen.dart`)
- Açılış Ekranı (`splash_screen.dart`)
- Soru Ekranı (`question_screen.dart`)
- UI Bileşenleri ve Entegrasyon

---

### 🎨 Oğuzhan Yusuf TOZLU — UI/UX Tasarımcı & Frontend

- AppBar Tasarımı (`custom_app_bar.dart`)
- Drawer Menü (`custom_drawer.dart`)
- Temel Sayfa Düzeni (`base_page.dart`)
- Kategori Kartları (`category_card.dart`)
- Arama Çubuğu (`search_bar.dart`)
- Buton Tasarımları (`custom_elevated_button.dart`, `custom_outlined_button.dart`)
- Metin Alanı Tasarımı (`custom_text_field.dart`)
- Duyarlı Tasarım ve Kullanıcı Deneyimi Testleri


## 🛠 Geliştirme Ortamı

Bu uygulamanın geliştirilmesi için aşağıdaki araçlar kullanılmıştır:

- *Flutter SDK*: Mobil uygulama geliştirme
- *Firebase CLI*: Bulut tabanlı servisler
- *Visual Studio Code*: Kod düzenleme ve geliştirme
- *Android Studio*: Android uygulama geliştirme
- *Git*: Versiyon kontrolü

## 🗨 Ek Notlar

- Kod yapısı modüler olacak şekilde düzenlenmiştir.
- Flutter tarafında responsive tasarıma önem verilmiştir.
- Proje, MVVM mimarisine benzer bir yapı ile yönetilmiştir.
- Backend ve MobSoft ayrı çalışabilir şekilde tasarlanmıştır.

## 🧩 Modülerlik ve Kod Yapısı

1. *Widgetlar:*
   - custom_app_bar.dart: Uygulamanın üst menüsü için özelleştirilmiş bir bileşen.
   - custom_drawer.dart: Yan menü (Drawer) için özelleştirilmiş bir bileşen.
   - category_card.dart: Kategori kartları için bir widget.
   - search_bar.dart: Arama çubuğu bileşeni.
   - custom_elevated_button.dart: Özelleştirilmiş buton bileşeni.
   - custom_outlined_button.dart: Çizgili buton bileşeni.
   - custom_text_field.dart: Özelleştirilmiş metin alanı bileşeni.

2. *Servisler:*
   - auth_service.dart: Kimlik doğrulama işlemleri için servis.
   - local_storage_service.dart: Yerel depolama işlemleri için servis.
   - database_helper.dart: Veritabanı işlemleri için yardımcı servis.

3. *Ekranlar (Screens):*
   - main_screen.dart: Ana ekran.
   - chat_screen.dart: Sohbet ekranı.
   - about_us_screen.dart: Hakkında ekranı.
   - profile_screen.dart: Profil ekranı.
   - settings_screen.dart: Ayarlar ekranı.
   - login_screen.dart: Giriş ekranı.
   - sign_up_screen.dart: Kayıt ekranı.
   - sign_with_github.dart: GitHub ile giriş ekranı.
   - sign_with_google.dart: Google ile giriş ekranı.
   - splash_screen.dart: Açılış ekranı.
   - question_screen.dart: Soru ekranı.

4. *Tema ve Yapılandırma:*
   - firebase_options.dart: Firebase yapılandırma bilgilerini içerir.
   - strings.dart: Uygulama genelinde kullanılan sabit metinler.

5. *Uzantılar (Extensions):*
   - context_extension.dart: Context ile ilgili uzantılar.

6. *Tekrar Kullanılabilirlik:*
   - Kodun farklı bölümleri (örneğin: kimlik doğrulama, veritabanı işlemleri) modüler yapılar sayesinde birden fazla yerde tekrar kullanılabilir.
   - Bu, kodun daha temiz ve sürdürülebilir olmasını sağlar.
