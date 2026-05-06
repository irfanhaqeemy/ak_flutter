import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:math' as math; // Guna untuk animation pusing

class ControlPage extends StatefulWidget {
  const ControlPage({super.key});

  @override
  State<ControlPage> createState() => _ControlPageState();
}

// Perlu guna 'TickerProviderStateMixin' untuk animation
class _ControlPageState extends State<ControlPage> with TickerProviderStateMixin {
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    // Setup animation controller untuk ikon berpusing
    _rotationController = AnimationController(
      duration: const Duration(seconds: 10), // Pusing 1 kali setiap 10 saat
      vsync: this,
    )..repeat(); // Suruh dia pusing terus tanpa henti
  }

  @override
  void dispose() {
    _rotationController.dispose(); // Wajib buang bila page ditutup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Rujukan ke folder 'CyberMonitoring' dalam Firebase
    final DatabaseReference dbRef = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL: "https://flutterauthapp-20e17-default-rtdb.asia-southeast1.firebasedatabase.app/"
    ).ref("CyberMonitoring");

    // URL Gambar Gempak (Tema Cyber/AI)
    const String cyberImageUrl = "https://images.unsplash.com/photo-1620712943543-bcc4688e7485?q=80&w=600&auto=format&fit=crop";
    // ^ Irfan, kau boleh ganti URL ni dengan URL gambar kau sendiri

    return Scaffold(
      backgroundColor: const Color(0xFF020205), // Hitam Cyber
      appBar: AppBar(
        title: const Text("CYBER CONTROL", style: TextStyle(color: Colors.cyanAccent, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // --- 1. FEATURE BARU: IMAGE URL (NetworkImage) ---
                // Kita letak dalam frame neon sikit
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.cyanAccent.withOpacity(0.5), width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      cyberImageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Tunjuk loading spinner sekejap sementara loading gambar
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
                      },
                      // Kalau URL mati atau takde internet
                      errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // --- 2. FEATURE BARU: ANIMATION (Rotating Icon) ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Kita guna 'RotationTransition' untuk pusing ikon
                    RotationTransition(
                      turns: _rotationController,
                      child: const Icon(Icons.bolt, size: 40, color: Colors.yellowAccent),
                    ),
                    const SizedBox(width: 15),
                    const Text("ACTUATOR SYSTEM", style: TextStyle(fontSize: 16, color: Colors.white, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
                  ],
                ),

                const SizedBox(height: 40),

                // --- KAWALAN RELAY (Active Low Logic) ---
                _buildControlButton(
                  label: "PUMP / RELAY ON",
                  icon: Icons.water_drop,
                  color: Colors.greenAccent,
                  onPressed: () => dbRef.update({"RelayStatus": 0}), // 0 = ON (Active Low)
                ),
                const SizedBox(height: 15),
                _buildControlButton(
                  label: "PUMP / RELAY OFF",
                  icon: Icons.power_off,
                  color: Colors.redAccent,
                  onPressed: () => dbRef.update({"RelayStatus": 1}), // 1 = OFF
                ),

                const Divider(height: 50, color: Colors.cyanAccent, thickness: 0.5),

                // --- KAWALAN LED & BUZZER (Sejajar) ---
                Row(
                  children: [
                    Expanded(
                      child: _buildControlButton(
                        label: "LED ON", icon: Icons.lightbulb, color: Colors.yellowAccent,
                        onPressed: () => dbRef.update({"LED": 1}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildControlButton(
                        label: "BUZZER ON", icon: Icons.warning_amber_rounded, color: Colors.orangeAccent,
                        onPressed: () => dbRef.update({"Buzzer": 1}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => dbRef.update({"LED": 0, "Buzzer": 0}), // Tutup dua-dua sekaligus
                  child: const Text("OFF ALL LED/BUZZER", style: TextStyle(color: Colors.white70)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget bantuan untuk buat butang nampak seragam (Tak berubah dari kod asal kau)
  Widget _buildControlButton({required String label, required IconData icon, required Color color, required VoidCallback onPressed}) {
    return ElevatedButton.icon(
      icon: Icon(icon, color: Colors.black, size: 20),
      label: Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
        shadowColor: color.withOpacity(0.5),
      ),
      onPressed: onPressed,
    );
  }
}