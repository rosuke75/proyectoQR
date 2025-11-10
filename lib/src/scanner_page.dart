import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Escanear código QR")),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          final Barcode barcode = barcodes.first;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Código detectado: ${barcode.rawValue ?? "Desconocido"}')),
          );
          Navigator.pop(context);
        },
      ),
    );
  }
}
