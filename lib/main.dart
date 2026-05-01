import 'package:flutter/material.dart';

void main() {
  runApp(const SmartLaundryApp());
}

class SmartLaundryApp extends StatelessWidget {
  const SmartLaundryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Laundry Hub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5), // Blue theme
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Modern default
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeTab(),
    const CalculatorTab(),
    const HistoryTab(),
    const MapsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Status',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Kalkulator',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Cabang',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// 1. HOME TAB (Tracking Status & Push Notification Mock)
// ---------------------------------------------------------
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Laundry Hub', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          // Push Notification Mock
          IconButton(
            icon: const Badge(
              label: Text('2'),
              child: Icon(Icons.notifications_outlined),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifikasi: Cucian Anda "INV-001" sudah selesai!')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Halo, Pelanggan Setia!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Lacak status cucian Anda saat ini:',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 24),
          _buildTrackingCard(
            invoice: 'INV-10293',
            status: 'Dicuci',
            date: '30 Apr 2026',
            progress: 0.3,
            color: Colors.blue,
            icon: Icons.local_laundry_service,
          ),
          const SizedBox(height: 16),
          _buildTrackingCard(
            invoice: 'INV-10294',
            status: 'Dijemur',
            date: '29 Apr 2026',
            progress: 0.6,
            color: Colors.orange,
            icon: Icons.wb_sunny,
          ),
          const SizedBox(height: 16),
          _buildTrackingCard(
            invoice: 'INV-10290',
            status: 'Siap Ambil',
            date: '28 Apr 2026',
            progress: 1.0,
            color: Colors.green,
            icon: Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingCard({
    required String invoice,
    required String status,
    required String date,
    required double progress,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  invoice,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  date,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withOpacity(0.2),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: color,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.grey[200],
                        color: color,
                        borderRadius: BorderRadius.circular(8),
                        minHeight: 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// 2. CALCULATOR TAB (Kalkulator Harga Otomatis)
// ---------------------------------------------------------
class CalculatorTab extends StatefulWidget {
  const CalculatorTab({super.key});

  @override
  State<CalculatorTab> createState() => _CalculatorTabState();
}

class _CalculatorTabState extends State<CalculatorTab> {
  final TextEditingController _amountController = TextEditingController();
  String _serviceType = 'Kiloan'; // Kiloan, Satuan
  double _totalPrice = 0.0;

  final double _pricePerKg = 6000.0;
  final double _pricePerPcs = 15000.0; // Contoh harga dry clean satuan

  void _calculatePrice() {
    double amount = double.tryParse(_amountController.text) ?? 0.0;
    setState(() {
      if (_serviceType == 'Kiloan') {
        _totalPrice = amount * _pricePerKg;
      } else {
        _totalPrice = amount * _pricePerPcs;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Harga'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'Kiloan', label: Text('Kiloan')),
                        ButtonSegment(value: 'Satuan', label: Text('Satuan')),
                      ],
                      selected: {_serviceType},
                      onSelectionChanged: (Set<String> newSelection) {
                        setState(() {
                          _serviceType = newSelection.first;
                          _calculatePrice();
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: _serviceType == 'Kiloan' ? 'Jumlah (Kg)' : 'Jumlah (Pcs)',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.scale),
                      ),
                      onChanged: (value) => _calculatePrice(),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Estimasi Total Harga:',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rp ${_totalPrice.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pesanan berhasil dibuat (Mock)')),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Buat Pesanan', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// 3. HISTORY TAB (Riwayat Transaksi)
// ---------------------------------------------------------
class HistoryTab extends StatelessWidget {
  const HistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> pastOrders = [
      {'date': '15 Apr 2026', 'type': 'Cuci Setrika Kiloan (3 Kg)', 'price': 'Rp 18.000'},
      {'date': '02 Apr 2026', 'type': 'Cuci Satuan (Jas)', 'price': 'Rp 25.000'},
      {'date': '20 Mar 2026', 'type': 'Cuci Selimut (2 Pcs)', 'price': 'Rp 30.000'},
      {'date': '10 Mar 2026', 'type': 'Cuci Setrika Kiloan (5 Kg)', 'price': 'Rp 30.000'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
      ),
      body: ListView.builder(
        itemCount: pastOrders.length,
        itemBuilder: (context, index) {
          final order = pastOrders[index];
          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.white),
            ),
            title: Text(order['type'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(order['date']),
            trailing: Text(
              order['price'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------
// 4. MAPS TAB (Integrasi Maps - Cabang Terdekat)
// ---------------------------------------------------------
class MapsTab extends StatelessWidget {
  const MapsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cabang Terdekat'),
      ),
      body: Column(
        children: [
          // Mock Map Area
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.grey[300],
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.map, size: 100, color: Colors.grey),
                Positioned(
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                    ),
                    child: const Text('Peta Interaktif (Mock)'),
                  ),
                ),
              ],
            ),
          ),
          // Branch List Area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: const [
                Text(
                  'Daftar Cabang',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                BranchCard(
                  name: 'Smart Laundry - Pusat',
                  address: 'Jl. Sudirman No. 123, Jakarta',
                  distance: '0.5 km',
                ),
                SizedBox(height: 12),
                BranchCard(
                  name: 'Smart Laundry - Cabang Thamrin',
                  address: 'Jl. M.H. Thamrin No. 45, Jakarta',
                  distance: '2.1 km',
                ),
                SizedBox(height: 12),
                BranchCard(
                  name: 'Smart Laundry - Cabang Kuningan',
                  address: 'Jl. H.R. Rasuna Said, Jakarta',
                  distance: '4.8 km',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BranchCard extends StatelessWidget {
  final String name;
  final String address;
  final String distance;

  const BranchCard({
    super.key,
    required this.name,
    required this.address,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.storefront, color: Colors.blue, size: 32),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(address),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Colors.red, size: 20),
            Text(distance, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
