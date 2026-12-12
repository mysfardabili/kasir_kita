import 'product_model.dart';

/// Satu baris di keranjang belanja.
///
/// Produk yang sama tidak ditambahkan sebagai baris baru, melainkan
/// [quantity] milik baris yang sudah ada yang ditambah (Tugas 1).
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  /// Subtotal baris = harga satuan x jumlah.
  double get subtotal => product.price * quantity;
}
