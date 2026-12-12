import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kasir_kita/main.dart';
import 'package:kasir_kita/models/product_model.dart';
import 'package:kasir_kita/pages/pos_page.dart';
import 'package:kasir_kita/providers/cart_provider.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('menu utama menampilkan tombol kasir dan katalog', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Masuk ke Mesin Kasir'), findsOneWidget);
    expect(find.text('Lihat Katalog (Sumber QR)'), findsOneWidget);
  });

  testWidgets('menu katalog dapat dibuka', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Lihat Katalog (Sumber QR)'));
    await tester.pumpAndSettle();

    expect(find.text('Katalog Produk (Untuk Scan)'), findsOneWidget);
    expect(find.text('BRG-001'), findsOneWidget);
  });

  group('CartProvider', () {
    test('produk yang sama digabung menjadi satu baris dan qty bertambah', () {
      final cart = CartProvider();
      final product = storeProducts[1]; // Roti Coklat, Rp 12.000

      cart.add(product);
      cart.add(product);
      cart.add(product);

      expect(cart.items.length, 1);
      expect(cart.items.first.quantity, 3);
      expect(cart.total, 36000);
    });

    test('produk berbeda menjadi baris terpisah', () {
      final cart = CartProvider()
        ..add(storeProducts[0])
        ..add(storeProducts[1]);

      expect(cart.items.length, 2);
      expect(cart.total, 17000);
    });

    test('remove dan clear mengosongkan keranjang', () {
      final cart = CartProvider()
        ..add(storeProducts[0])
        ..add(storeProducts[1]);

      cart.remove(storeProducts[0].code);
      expect(cart.items.length, 1);

      cart.clear();
      expect(cart.isEmpty, isTrue);
      expect(cart.total, 0);
    });
  });

  testWidgets('keranjang menampilkan qty gabungan dan total', (tester) async {
    final cart = CartProvider()
      ..add(storeProducts[1])
      ..add(storeProducts[1]);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: cart,
        child: const MaterialApp(home: POSPage()),
      ),
    );

    expect(find.text('2x Roti Coklat'), findsOneWidget);
    expect(find.textContaining('Rp 24.000'), findsWidgets);
  });

  testWidgets('tombol bayar nonaktif saat keranjang kosong', (tester) async {
    final cart = CartProvider();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: cart,
        child: const MaterialApp(home: POSPage()),
      ),
    );

    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Bayar Sekarang'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('pembayaran mengosongkan keranjang', (tester) async {
    final cart = CartProvider()..add(storeProducts[2]);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: cart,
        child: const MaterialApp(home: POSPage()),
      ),
    );

    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Total belanja'), findsOneWidget);

    await tester.tap(find.text('Ya'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(cart.isEmpty, isTrue);
    expect(find.text('Transaksi Berhasil!'), findsOneWidget);
  });
}
