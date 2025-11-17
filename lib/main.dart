import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout: Nama dan NIM Anda',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 18)),
        // contoh ThemeData untuk konsistensi tombol
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }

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
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Title Section
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // (a) teks pertama di dalam Container untuk padding bottom
                // (b) teks lokasi (abu-abu)
                Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Wisata Gunung di Batu',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  'Buah Batu, Bandung, Indonesia',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          // (c) ikon bintang berwarna merah + teks "41"
          const Icon(Icons.star, color: Colors.red),
          const SizedBox(width: 8),
          const Text('41'),
        ],
      ),
    );

    // Button Section
    Color color = Theme.of(context).primaryColor;
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        (context.findAncestorWidgetOfExactType<MyApp>() as MyApp?)?._buildButtonColumn(color, Icons.call, 'CALL') ?? _fallbackButtonColumn(color, Icons.call, 'CALL'),
        (context.findAncestorWidgetOfExactType<MyApp>() as MyApp?)?._buildButtonColumn(color, Icons.near_me, 'ROUTE') ?? _fallbackButtonColumn(color, Icons.near_me, 'ROUTE'),
        (context.findAncestorWidgetOfExactType<MyApp>() as MyApp?)?._buildButtonColumn(color, Icons.share, 'SHARE') ?? _fallbackButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    // Text Section
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Carilah teks di internet yang sesuai '
        'dengan foto atau tempat wisata yang ingin '
        'Anda tampilkan. '
        'Tambahkan nama dan NIM Anda sebagai '
        'identitas hasil pekerjaan Anda. '
        'Selamat mengerjakan.',
        softWrap: true,
      ),
    );

    // Image section + gabungkan semuanya dalam ListView (agar scrollable)
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter layout demo')),
      body: ListView(
        children: [
          titleSection,
          buttonSection,
          textSection,
          // Image (asumsi assets/images/wisata.jpg)
          Image.asset(
            'assets/images/apung.jpg',
            fit: BoxFit.cover,
            height: 240,
            width: double.infinity,
          ),
          const SizedBox(height: 16),
          // Contoh daftar panjang (ListView.builder tidak bisa nested tanpa shrinkwrap) -> gunakan Column + ListView.builder melalui SizedBox
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('Contoh daftar item (1..30):', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          SizedBox(
            height: 300,
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.place),
                title: Text('Item ke-${index + 1}'),
                subtitle: const Text('Deskripsi singkat item'),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          if (i == 0) return; // sudah di home
          if (i == 1) Navigator.pushNamed(context, '/profile');
          if (i == 2) Navigator.pushNamed(context, '/settings');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  // fallback bila findAncestor gagal (sebagai cadangan)
  Column _fallbackButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: color),
          ),
        ),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // contoh konten profil
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
            const SizedBox(height: 12),
            const Text('Nama Anda', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text('NIM: 1234567890'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Mode Gelap (contoh)'),
            value: false,
            onChanged: (v) {},
          ),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('Ubah Tema (contoh)'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Tentang'),
            subtitle: const Text('Praktikum Layout & Styling'),
          ),
        ],
      ),
    );
  }
}
