import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AsistanEkrani extends StatelessWidget {
  const AsistanEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8), // Hafif gri-mavi arka plan
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Can Yoldaşım", style: TextStyle(color: Colors.blue.shade400)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ÜST BAŞLIK VE PROFİL RESMİ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // İki yana yaslama düzeltildi
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.assistantTitle,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
                    ),
                    Text(
                      l10n.assistantSubtitle,
                      style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage('assets/images/profil.png'),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // 2x2 BUTON IZGARASI
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 0.55, // Butonların boyu ekranla daha uyumlu hale getirildi
                children: [
                  _asistanButonu(
                    icon: Icons.camera_alt_outlined,
                    text: l10n.whoIsThis,
                    renk: Colors.blue.shade500,
                    onPressed: () {},
                  ),
                  _asistanButonu(
                    icon: Icons.center_focus_weak,
                    text: l10n.whatIsThis,
                    renk: Colors.blue.shade500,
                    onPressed: () {},
                  ),
                  _asistanButonu(
                    icon: Icons.medical_services_outlined,
                    text: l10n.myMedicines,
                    renk: Colors.blue.shade500,
                    onPressed: () {},
                  ),
                  _asistanButonu(
                    icon: Icons.phone_in_talk_outlined,
                    text: l10n.helpHome,
                    renk: const Color(0xFFD84315),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ÖZEL BUTON TASARIMI
  Widget _asistanButonu({required IconData icon, required String text, required Color renk, required VoidCallback onPressed}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: renk,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        elevation: 4,
      ),
      onPressed: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 55), // İkon boyutu optimize edildi
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}