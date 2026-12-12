import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product_model.dart';

/// State keranjang belanja yang dibagikan ke seluruh halaman lewat Provider
/// (nilai tambah Praktikum 6, mengacu pola Praktikum 4).
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  /// Daftar item keranjang yang hanya boleh dibaca dari luar.
  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;

  /// Total seluruh belanjaan.
  double get total =>
      _items.fold<double>(0, (sum, item) => sum + item.subtotal);

  /// Menambah produk ke keranjang.
  ///
  /// Jika produk dengan kode yang sama sudah ada, jumlahnya yang ditambah
  /// sehingga keranjang tidak berisi baris ganda (Tugas 1).
  void add(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.code == product.code,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }

    notifyListeners();
  }

  /// Menghapus satu baris keranjang berdasarkan kode produk (Tugas 3).
  void remove(String code) {
    _items.removeWhere((item) => item.product.code == code);
    notifyListeners();
  }

  /// Mengosongkan keranjang setelah pembayaran (Tugas 2).
  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
