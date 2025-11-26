// lib/main.dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // NOTE: ganti nilai ini dengan nama & NIM Anda sebelum kumpul
  static const String studentName = 'Nasihuy Korupsuy';
  static const String studentNim = '770707070707';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout: $studentName - $studentNim',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 18)),
      ),
      home: const MainShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    ProfilePage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum Modul 9 - Layout & Styling')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

/* --------------------------
   Halaman Home (isi praktikum)
   -------------------------- */
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Helper untuk membuat button column
  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // ===== Title Section (jawaban a, b, c) =====
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32), // seluruh baris diberi padding 32
      child: Row(
        children: [
          // a) Column dalam Expanded dan crossAxisAlignment.start
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // b) Baris pertama teks di dalam Container dengan padding bottom = 8
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Wisata Gunung di Batu',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                // teks kedua warna abu-abu
                Text(
                  'Buah Batu, Bandung, Indonesia',
                  style: TextStyle(color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          // c) ikon bintang berwarna merah dan teks "41"
          const Icon(Icons.star, color: Colors.red),
          const SizedBox(width: 8),
          const Text('41'),
        ],
      ),
    );

    // ===== Button Section (menggunakan helper) =====
    Color color = Theme.of(context).primaryColor;
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    // ===== Text Section =====
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        // Silakan ganti bagian "Nama dan NIM Anda" sebelum kumpul
        'Carilah teks di internet yang sesuai dengan foto atau tempat wisata yang ingin Anda tampilkan. '
        'Tambahkan nama dan NIM Anda sebagai identitas hasil pekerjaan Anda. '
        'Selamat mengerjakan.',
        softWrap: true,
      ),
    );

    // ===== Image Section + Susun seluruh bagian dalam ListView agar bisa scroll =====
    return ListView(
      children: [
        // Gambar: ganti nama file sesuai gambar Anda di assets/images/
        Image.asset(
          'assets/images/gunung.jpg',
          width: double.infinity,
          height: 240,
          fit: BoxFit.cover,
        ),
        titleSection,
        buttonSection,
        textSection,
      ],
    );
  }
}

/* --------------------------
   Halaman Profile
   -------------------------- */
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder profile - mahasiswa ganti dengan data nyata
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 60)),
            const SizedBox(height: 16),
            Text(
              MyApp.studentName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(MyApp.studentNim, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text(
              'Izinnn , '
              'DPR, dan Batalkan Rkuhp karena tidak ada relevansi dan sangat overpover untuk pejabatr',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/* --------------------------
   Halaman Settings
   -------------------------- */
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notif = true;
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          title: const Text('Notifikasi'),
          value: _notif,
          onChanged: (v) => setState(() => _notif = v),
        ),
        SwitchListTile(
          title: const Text('Mode Gelap (contoh)'),
          value: _dark,
          onChanged: (v) => setState(() => _dark = v),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.info),
          title: const Text('Tentang Praktikum'),
          subtitle: const Text(
            'Modul 9 - Layout dan Styling (Flexible, ListView, GridView, Themes)',
          ),
        ),
      ],
    );
  }
}
