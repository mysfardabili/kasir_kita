import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../models/product_model.dart';

/// Halaman katalog yang menampilkan QR code tiap produk.
///
/// Karena tidak ada barang fisik ber-QR, halaman ini dipakai sebagai
/// "sumber QR": buka di HP kedua (atau tampilkan screenshot-nya di laptop),
/// lalu pindai dengan HP yang menjalankan mesin kasir.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Produk (Untuk Scan)')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              'Tampilkan QR di bawah ini pada perangkat lain, lalu pindai '
              'dari halaman Mesin Kasir.',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: storeProducts.length,
              itemBuilder: (context, index) {
                final product = storeProducts[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        QrImageView(
                          data: product.code,
                          size: 100,
                          version: QrVersions.auto,
                          backgroundColor: Colors.white,
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                product.code,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              Text(
                                _currency.format(product.price),
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
