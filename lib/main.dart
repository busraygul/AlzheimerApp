import 'package:flutter/material.dart';

void main() {
  runApp(const AlzheimerApp());
}

class AlzheimerApp extends StatelessWidget {
  const AlzheimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Sağ üstteki "debug" yazısını kaldırır
      title: 'NP-Bilişsel Koruyucu',
      theme: ThemeData(
        // Uygulamanın ana rengini mavi yaptık (güven verir ve nettir)
        primarySwatch: Colors.blue,
      ),
      home: const GirisEkrani(),
    );
  }
}

class GirisEkrani extends StatelessWidget {
  const GirisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Üst barı şimdilik sade tuttuk
      appBar: AppBar(
        title: const Text("NP-Bilişsel Koruyucu"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Butonları dikeyde ortalar
            children: [
              // HASTA GİRİŞ BUTONU
              SizedBox(
                width: double.infinity, // Ekranı enlemesine kaplar
                height: 100, // Buton boyunu büyüttük
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade900, // Lacivert (Yüksek kontrast)
                    foregroundColor: Colors.white, // Beyaz yazı
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    print("Hasta girişi tıklandı");
                  },
                  child: const Text("HASTA GİRİŞİ", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 40), // İki buton arasına boşluk koyduk

              // YAKIN GİRİŞ BUTONU
              SizedBox(
                width: double.infinity,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade700, // Farklı bir net renk
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    print("Yakın girişi tıklandı");
                  },
                  child: const Text("YAKIN GİRİŞİ", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}