import 'package:flutter/material.dart';

void main() {
  runApp(const StockAnalyzerApp());
}

class StockAnalyzerApp extends StatelessWidget {
  const StockAnalyzerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stock Trend Analyzer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E),
          primary: const Color(0xFF1A237E),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FE),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const PredictionPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.show_chart), label: 'Market'),
          NavigationDestination(icon: Icon(Icons.psychology), label: 'Predict'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

// --- 1. HOME PAGE ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Analyzer', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Market Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildMarketCard("IHSG", "7,234.50", "+0.45%"),
          const SizedBox(height: 24),
          const Text("My Watchlist", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          _buildStockItem(context, "BBCA", "Bank Central Asia", "9,850", "+1.2%", true),
          _buildStockItem(context, "GOTO", "GoTo Gojek Tokopedia", "65", "-2.4%", false),
          _buildStockItem(context, "TLKM", "Telkom Indonesia", "3,920", "+0.5%", true),
        ],
      ),
    );
  }

  Widget _buildMarketCard(String name, String price, String change) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A237E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(color: Colors.white70)),
          Text(price, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(change, style: const TextStyle(color: Colors.greenAccent)),
        ],
      ),
    );
  }

  Widget _buildStockItem(BuildContext context, String symbol, String name, String price, String change, bool isUp) {
    return Card(
      margin: const EdgeInsets.only(top: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
      child: ListTile(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => StockDetailPage(symbol: symbol))),
        title: Text(symbol, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(name),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("Rp $price", style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(change, style: TextStyle(color: isUp ? Colors.green : Colors.red)),
          ],
        ),
      ),
    );
  }
}

// --- 2. DETAIL PAGE ---
class StockDetailPage extends StatelessWidget {
  final String symbol;
  const StockDetailPage({super.key, required this.symbol});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(symbol)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Center(child: Text("Interactive Chart Placeholder")),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['1D', '1W', '1M', '1Y', 'ALL'].map((e) => Chip(label: Text(e))).toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A237E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {},
                child: const Text("Analyze Prediction"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- 3. PREDICTION PAGE ---
class PredictionPage extends StatelessWidget {
  const PredictionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trend Analysis")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, size: 80, color: Colors.amber),
            const SizedBox(height: 16),
            const Text("Bullish Sentiment", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text("Confidence Score: 85%", style: TextStyle(color: Colors.green)),
            const Padding(
              padding: EdgeInsets.all(24.0),
              child: Text(
                "Based on MA20 and RSI indicators, the stock shows strong upward momentum for the next 5 days.",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 4. PROFILE PAGE ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          const SizedBox(height: 12),
          const Text("Investor Muda", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("investor@email.com"),
          const Divider(height: 40),
          ListTile(leading: const Icon(Icons.account_balance_wallet), title: const Text("Portfolio"), trailing: const Icon(Icons.chevron_right), onTap: () {}),
          ListTile(leading: const Icon(Icons.notifications), title: const Text("Alerts"), trailing: const Icon(Icons.chevron_right), onTap: () {}),
          ListTile(leading: const Icon(Icons.settings), title: const Text("Settings"), trailing: const Icon(Icons.chevron_right), onTap: () {}),
        ],
      ),
    );
  }
}
