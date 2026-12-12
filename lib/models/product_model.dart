/// Model produk yang dijual di toko.
class Product {
  /// ID unik produk. Nilai inilah yang ditanamkan ke dalam QR code.
  final String code;
  final String name;
  final double price;

  const Product({required this.code, required this.name, required this.price});
}

/// Database barang toko (hardcoded) sebagai pengganti database sungguhan.
const List<Product> storeProducts = [
  Product(code: 'BRG-001', name: 'Air Mineral 600ml', price: 5000),
  Product(code: 'BRG-002', name: 'Roti Coklat', price: 12000),
  Product(code: 'BRG-003', name: 'Keripik Pedas', price: 15000),
  Product(code: 'BRG-004', name: 'Kopi Botol', price: 8500),
];
