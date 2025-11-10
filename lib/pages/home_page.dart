// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_navigation_demo/pages/about_page.dart';
import 'package:flutter_navigation_demo/pages/feedback_form_page.dart';
import 'package:flutter_navigation_demo/widgets/menu_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    MenuContent(),
    AboutPage(), // Ini tidak akan error karena about_page.dart diimpor
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Menu Utama' : 'Tentang Aplikasi'),
      ),
      body: IndexedStack( // IndexedStack menjaga state halaman saat berpindah tab
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard_rounded),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}

// Konten untuk tab menu
class MenuContent extends StatelessWidget {
  const MenuContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade50, // Memberi warna background lembut
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        children: [
          MenuCard(
            title: 'Beri Umpan Balik',
            subtitle: 'Kirim kritik dan saran Anda',
            icon: Icons.edit_note_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FeedbackFormPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
