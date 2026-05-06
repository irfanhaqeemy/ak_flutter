import 'package:flutter/material.dart';

class ReferencePage extends StatelessWidget {
  const ReferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Academic Integrity")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Card(
              color: Colors.cyan,
              child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  "Integrity Statement: This CyberMonitoring system is developed as part of an academic final year project. All sources and libraries used are credited below.",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text("TECHNICAL REFERENCES:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.cyan)),
            const Divider(color: Colors.cyan),

            _refItem("Firebase ESP32 Library", "Used for MCU-to-Cloud communication (by Mobizt)."),
            _refItem("Flutter Material Design", "Used for the mobile application UI components."),
            _refItem("Real-time Database API", "Firebase documentation for data streaming."),
            _refItem("HC-SR04 Datasheet", "Referenced for ultrasonic pulse timing logic."),

            const SizedBox(height: 30),
            const Text("DEVELOPER:", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Irfan Haqeemy"),
            const Text("Final Year Project - Sem 4"),
          ],
        ),
      ),
    );
  }

  Widget _refItem(String title, String desc) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.check_circle, color: Colors.cyan, size: 20),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(desc),
    );
  }
}