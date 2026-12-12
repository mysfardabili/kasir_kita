# KasirKita — Praktikum 6 (Interaksi QR Code)

Aplikasi kasir sederhana: memindai QR code produk dengan kamera, mencari produk di
database dummy, menambahkan ke keranjang, lalu menghitung total belanja dalam Rupiah.

## Fitur

- **Katalog QR** — menampilkan QR code tiap produk sebagai sumber untuk dipindai.
- **Pemindai QR** — `mobile_scanner`, kamera asli, `DetectionSpeed.noDuplicates`,
  flag `_handled` agar satu kode tidak diproses dua kali, dan tombol senter.
- **Keranjang + Qty (Tugas 1)** — produk yang sama digabung menjadi satu baris,
  jumlahnya bertambah (`2x Roti Coklat … Rp 24.000`).
- **Bayar Sekarang (Tugas 2)** — dialog konfirmasi total, keranjang dikosongkan,
  SnackBar "Transaksi Berhasil!", tombol nonaktif saat keranjang kosong.
- **Hapus per item (Tugas 3)** — geser baris keranjang ke kiri (`Dismissible`).
- **Nilai tambah** — state keranjang dikelola `CartProvider` (Provider), dan
  tombol senter di halaman pemindai.
- Format Rupiah dengan `intl` (`NumberFormat.currency(locale: 'id_ID')`).

## Struktur

```
lib/
|- main.dart                    # entry point, MainMenu, ChangeNotifierProvider
|- models/
|  |- product_model.dart        # Product + storeProducts (database dummy)
|  `- cart_item.dart            # CartItem (product + quantity + subtotal)
|- providers/
|  `- cart_provider.dart        # state keranjang: add (merge qty), remove, clear
|- pages/
|  |- catalog_page.dart         # katalog QR (sumber pindai)
|  |- scanner_page.dart         # MobileScanner + senter
|  `- pos_page.dart             # total, keranjang, Dialog bayar, Dismissible
`- test/
   `- widget_test.dart          # 8 test (provider, UI keranjang, pembayaran)
```

## Cara Menjalankan

```bash
flutter pub get
flutter run          # gunakan HP Android asli, bukan emulator
```

Uji pemindaian:

1. HP A: buka **Masuk ke Mesin Kasir** → **Scan Produk** → izinkan kamera.
2. HP B (atau screenshot di laptop): buka **Lihat Katalog (Sumber QR)**.
3. Pindai QR `BRG-001` dua kali → keranjang menampilkan `2x Air Mineral 600ml`.
4. Pindai QR dari internet → muncul dialog **Produk Tidak Dikenal**.
5. Geser item ke kiri untuk menghapus, lalu tekan **Bayar Sekarang**.

## Daftar Kode Produk

| Kode | Produk | Harga |
|---|---|---|
| BRG-001 | Air Mineral 600ml | Rp 5.000 |
| BRG-002 | Roti Coklat | Rp 12.000 |
| BRG-003 | Keripik Pedas | Rp 15.000 |
| BRG-004 | Kopi Botol | Rp 8.500 |

## Verifikasi

```bash
flutter analyze   # No issues found
flutter test      # All tests passed (8)
flutter build apk --debug
```

## Catatan Teknis

- Izin kamera: `android/app/src/main/AndroidManifest.xml` (`android.permission.CAMERA`)
  dan `ios/Runner/Info.plist` (`NSCameraUsageDescription`).
- `firstOrNull` di `pos_page.dart` memakai `package:collection` karena Flutter versi
  ini tidak mengekspor ekstensi tersebut dari `material.dart`.
- `mobile_scanner` 7.x membutuhkan `minSdk` 23; proyek ini memakai default Flutter
  (`minSdk 24`).
- Emulator umumnya menampilkan layar hitam pada kamera — wajib HP asli.
