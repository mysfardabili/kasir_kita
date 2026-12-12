import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Halaman pemindai QR.
///
/// Dibuat sebagai halaman terpisah agar [MobileScannerController] bisa
/// di-dispose dengan benar. Setelah satu kode terbaca, halaman ditutup dan
/// isi kode dikembalikan ke halaman pemanggil lewat [Navigator.pop].
class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  /// Mencegah kode yang sama diproses dua kali.
  bool _handled = false;

  @override
  void dispose() {
    // Controller wajib ditutup agar kamera dilepas saat halaman ditutup.
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;

    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.isNotEmpty) {
        _handled = true;
        Navigator.pop(context, value); // kirim hasil ke halaman sebelumnya
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Produk'),
        actions: [
          // Nilai tambah: tombol senter untuk memindai di tempat redup.
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: _controller,
            builder: (context, state, child) {
              final isOn = state.torchState == TorchState.on;
              final isUnavailable = state.torchState == TorchState.unavailable;

              return IconButton(
                tooltip: isOn ? 'Matikan senter' : 'Nyalakan senter',
                onPressed: isUnavailable
                    ? null
                    : () => _controller.toggleTorch(),
                icon: Icon(isOn ? Icons.flash_on : Icons.flash_off),
              );
            },
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            tapToFocus: true,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: Colors.black54,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'Arahkan kamera ke QR code produk',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
