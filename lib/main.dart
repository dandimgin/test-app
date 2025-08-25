import 'package:flutter/material.dart';

void main() => runApp(const CosmosApp());

class CosmosApp extends StatelessWidget {
  const CosmosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cosmos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        fontFamily: 'Roboto',
      ),
      home: const MainPage(),
    );
  }
}


class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final _pages = [
      const HomePage(),
      DealsPage(onBackToHome: () => setState(() => _index = 0)),
      const ChatPage(),
      ProfilePage(onBackToHome: () => setState(() => _index = 0)),
    ];

    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.local_offer_outlined), selectedIcon: Icon(Icons.local_offer), label: 'Promo'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}



class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final List<Map<String, dynamic>> features = [
    {"icon": Icons.flight_takeoff, "title": "MoveNow", "desc": "Pesan antar cepat untuk perjalanan dekat."},
    {"icon": Icons.directions_car, "title": "DriveMe", "desc": "Mobil nyaman untuk pergi bareng teman."},
    {"icon": Icons.lunch_dining, "title": "BiteBox", "desc": "Makan favoritmu, sekali klik."},
    {"icon": Icons.inventory_2, "title": "ShipIt", "desc": "Kirim paket ringan sampai hari ini."},
    {"icon": Icons.shopping_bag, "title": "FreshMart", "desc": "Belanja kebutuhan harian cepat."},
    {"icon": Icons.account_balance_wallet, "title": "VaultPay", "desc": "Dompet digital serba bisa."},
    {"icon": Icons.fitness_center, "title": "FitEats", "desc": "Menu sehat khusus buatmu."},
    {"icon": Icons.apps, "title": "More", "desc": "Layanan lain yang seru."},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Search + Banner
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari apa hari ini?',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      height: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7F7FD5), Color(0xFF86A8E7), Color(0xFF91EAE4)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        image: const DecorationImage(
                          image: NetworkImage('https://images.unsplash.com/photo-1512295767273-ac109ac3acfa?q=80&w=1200&auto=format&fit=crop'),
                          fit: BoxFit.cover,
                          opacity: .25,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            'Halo, selamat datang di Cosmos ✨\nTemukan hal seru di sekitar kamu!',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Kartu Saldo + aksi cepat
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Cosmos Vault', style: TextStyle(fontSize: 12, color: Colors.black54)),
                            SizedBox(height: 2),
                            Text('Rp 120.530', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      _quickAction(Icons.qr_code, 'Scan'),
                      const SizedBox(width: 12),
                      _quickAction(Icons.add_circle, 'Top Up'),
                      const SizedBox(width: 12),
                      _quickAction(Icons.more_horiz, 'Lainnya'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Grid fitur
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: GridView.builder(
                  itemCount: features.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: .9,
                  ),
                  itemBuilder: (context, i) {
                    final f = features[i];
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(title: f['title'], desc: f['desc'], icon: f['icon']),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.indigo.withOpacity(.12),
                              child: Icon(f['icon'], color: Colors.indigo, size: 28),
                            ),
                            const SizedBox(height: 6),
                            Text(f['title'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Promo section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(.08),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.local_activity, size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Promo pekan ini: Diskon 40% untuk BiteBox & gratis ongkir ShipIt!',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _quickAction(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.indigo.withOpacity(.1),
          child: Icon(icon, color: Colors.indigo),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}


class DetailPage extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;
  const DetailPage({super.key, required this.title, required this.desc, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(radius: 50, backgroundColor: Colors.indigo.withOpacity(.12), child: Icon(icon, size: 50, color: Colors.indigo)),
              const SizedBox(height: 20),
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(desc, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
              const SizedBox(height: 24),
              FilledButton(onPressed: () {}, child: const Text('Coba Sekarang')),
            ],
          ),
        ),
      ),
    );
  }
}


class DealsPage extends StatelessWidget {
  final VoidCallback onBackToHome;
  const DealsPage({super.key, required this.onBackToHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBackToHome,
        ),
        title: const Text("Promo Spesial"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _promoCard("Diskon 50% Makanan", "Nikmati makanan favoritmu setengah harga!", "https://picsum.photos/300/200?1"),
          _promoCard("Gratis Ongkir", "Pesan sekarang tanpa biaya ongkir!", "https://picsum.photos/300/200?2"),
          _promoCard("Cashback 20%", "Dapatkan cashback untuk setiap transaksi!", "https://picsum.photos/300/200?3"),
        ],
      ),
    );
  }

  Widget _promoCard(String title, String subtitle, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class ChatPage extends StatelessWidget {
  const ChatPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: const Center(child: Text('Belum ada pesan')),
    );
  }
}


class ProfilePage extends StatelessWidget {
  final VoidCallback onBackToHome;
  const ProfilePage({super.key, required this.onBackToHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBackToHome,
        ),
        title: const Text('Profile'),
      ),
      body: Column(
        children: [
          // Header cantik
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A79F7), Color(0xFF8AB4F8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 46,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/200?img=5'),
                ),
                SizedBox(height: 10),
                Text('Dandi Fairuz', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('df@example.com', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          // Menu
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _tile(Icons.edit, 'Edit Profile', 'Ubah nama & email', () {}),
                _tile(Icons.location_on_outlined, 'Alamat', 'Atur alamat favorit', () {}),
                _tile(Icons.lock_outline, 'Keamanan', 'Password & verifikasi', () {}),
                _tile(Icons.help_outline, 'Bantuan', 'Pusat bantuan', () {}),
                const Divider(),
                _tile(Icons.logout, 'Logout', 'Keluar dari akun', () {}, isDanger: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _tile(IconData icon, String title, String sub, VoidCallback onTap, {bool isDanger = false}) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: isDanger ? Colors.red.withOpacity(.1) : Colors.indigo.withOpacity(.1),
        child: Icon(icon, color: isDanger ? Colors.red : Colors.indigo),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: isDanger ? Colors.red : null)),
      subtitle: Text(sub),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
