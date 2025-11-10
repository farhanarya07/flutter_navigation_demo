// lib/pages/about_page.dart
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil tema warna dari aplikasi
    final Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      // Kita tidak memerlukan AppBar di sini karena sudah ada di HomePage
      body: ListView(
        padding: EdgeInsets.zero, // Menghilangkan padding default ListView
        children: <Widget>[
          // --- 1. Header dengan Gradasi dan Logo ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, Colors.indigo.shade300],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              children: <Widget>[
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.explore_rounded, // Ikon yang melambangkan navigasi
                    size: 50,
                    color: Colors.indigo,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Flutter Navigation Demo',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Versi 1.0.0 (Build 1)',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // --- 2. Konten Isi Halaman ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Fitur Utama',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildFeatureTile(
                  icon: Icons.alt_route_rounded,
                  title: 'Navigasi Multi-Halaman',
                  subtitle: 'Berpindah antar halaman menggunakan Navigator.',
                ),
                _buildFeatureTile(
                  icon: Icons.move_up_rounded,
                  title: 'Pengiriman Data',
                  subtitle: 'Mengirim informasi dari form ke halaman detail.',
                ),
                _buildFeatureTile(
                  icon: Icons.call_to_action_rounded,
                  title: 'Bottom Navigation Bar',
                  subtitle: 'Navigasi utama yang mudah diakses di bagian bawah.',
                ),
                _buildFeatureTile(
                  icon: Icons.palette_rounded,
                  title: 'Desain Material 3',
                  subtitle: 'Tampilan modern dan responsif sesuai standar Google.',
                ),

                const Divider(height: 40),

                // --- 3. Kartu Tambahan ---
                Center(
                  child: Card(
                    color: Colors.indigo.shade50,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.indigo.shade100),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.code_rounded, color: Colors.indigo),
                          SizedBox(width: 8),
                          Text(
                            'Dibuat dengan Flutter',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.favorite_rounded, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk membuat baris fitur lebih rapi
  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: Colors.indigo, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
