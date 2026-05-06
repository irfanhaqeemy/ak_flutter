import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'login_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DatabaseReference dbRef = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL: "https://flutterauthapp-20e17-default-rtdb.asia-southeast1.firebasedatabase.app/"
    ).ref("CyberMonitoring");

    return Scaffold(
      backgroundColor: const Color(0xFF020205),
      appBar: AppBar(
        title: const Text("SYSTEM STATUS", style: TextStyle(letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.power_settings_new, color: Colors.redAccent),
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage())),
          )
        ],
      ),
      body: StreamBuilder(
        stream: dbRef.onValue,
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
          }

          final data = Map<dynamic, dynamic>.from(snapshot.data!.snapshot.value as Map);

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                _cyberCard("WATER LVL", "${data['Distance'] ?? 0}", "cm", Icons.waves, Colors.blueAccent),
                _cyberCard("GAS LVL", "${data['Gas'] ?? 0}", "%", Icons.gas_meter, Colors.orangeAccent),
                _cyberCard("SOIL MOIST", "${data['Soil'] ?? 0}", "%", Icons.water_drop, Colors.greenAccent),
                _cyberCard("RELAY", (data['RelayStatus'] == 0) ? "ACTIVE" : "STANDBY", "",
                    Icons.bolt, (data['RelayStatus'] == 0) ? Colors.cyanAccent : Colors.white24),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _cyberCard(String title, String value, String unit, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 10),
          Text(title, style: TextStyle(color: color.withOpacity(0.6), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
              const SizedBox(width: 4),
              Text(unit, style: const TextStyle(fontSize: 12, color: Colors.white38)),
            ],
          ),
        ],
      ),
    );
  }
}