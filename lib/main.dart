import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'control_page.dart';
import 'reference_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDA3gMAn_1uK-5zmjCyj2hmq7RXsv58TPM",
        appId: "1:518541816118:android:91899d05337919e02ac397",
        messagingSenderId: "254471556857",
        projectId: "flutterauthapp-20e17",
        databaseURL: "https://flutterauthapp-20e17-default-rtdb.asia-southeast1.firebasedatabase.app/",
      ),
    );
  } catch (e) {
    print("Firebase Init Error: $e");
  }
  runApp(const CyberMonitoringApp());
}

class CyberMonitoringApp extends StatelessWidget {
  const CyberMonitoringApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Setting tema supaya nampak lebih 'Cyber' secara global
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.cyanAccent,
        scaffoldBackgroundColor: const Color(0xFF05050A),
        fontFamily: 'Roboto', // Kau boleh tukar kalau ada font custom
      ),
      home: const LoginPage(),
      routes: {
        '/login': (context) => const LoginPage(),
        '/main': (context) => const MainNavigation(),
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // List page tetap sama
  final List<Widget> _pages = [
    const DashboardPage(),
    const ControlPage(),
    const ReferencePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        // Tambah sikit shadow kat atas bar
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10)
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: const Color(0xFF0A0A12), // Warna gelap sikit dari body
          selectedItemColor: Colors.cyanAccent,
          unselectedItemColor: Colors.white24,
          selectedFontSize: 12,
          unselectedFontSize: 10,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.grid_view_rounded),
                label: "STATUS"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings_input_component),
                label: "CONTROL"
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.menu_book_rounded),
                label: "REFERENCE"
            ),
          ],
        ),
      ),
    );
  }
}