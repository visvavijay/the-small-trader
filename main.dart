import 'package:flutter/material.dart';
import 'chart_screen.dart';

void main() {
  runApp(const SmallTraderApp());
}

class SmallTraderApp extends StatelessWidget {
  const SmallTraderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Small Trader',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      'Live NSE Data',
      'Candlestick Charts',
      'Paper Trading',
      'Portfolio',
      'Trading Journal',
      'Price Alerts',
      'Market News',
      'Dark Mode',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('The Small Trader Real-Time')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                title: Text('Virtual Balance'),
                subtitle: Text('₹10,00,000'),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              child: const Text('Open Chart'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChartScreen()),
                );
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: features.map((f) => Card(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        f,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
