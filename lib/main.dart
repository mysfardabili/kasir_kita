import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/catalog_page.dart';
import 'pages/pos_page.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CartProvider diletakkan di atas MaterialApp agar state keranjang tetap
    // hidup saat berpindah halaman.
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'KasirKita',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.blue),
        home: const MainMenu(),
      ),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Sistem Kasir')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.storefront, size: 72, color: colors.primary),
              const SizedBox(height: 12),
              Text(
                'KasirKita',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pindai QR produk, hitung total otomatis.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const POSPage()),
                ),
                icon: const Icon(Icons.point_of_sale),
                label: const Text('Masuk ke Mesin Kasir'),
                style: FilledButton.styleFrom(minimumSize: const Size(260, 52)),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CatalogPage()),
                ),
                icon: const Icon(Icons.qr_code),
                label: const Text('Lihat Katalog (Sumber QR)'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(260, 52),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
