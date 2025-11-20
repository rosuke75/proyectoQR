import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  bool _isHandled = false; // ✅ evita múltiples ejecuciones

  Future<void> _handleScan(BuildContext context, String? rawValue) async {
    if (_isHandled) return;
    _isHandled = true;

    if (rawValue == null || rawValue.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Código QR vacío o inválido")),
      );
      return;
    }

    // ✅ Intentar abrir el enlace
    final Uri? uri = Uri.tryParse(rawValue);
    if (uri != null) {
      try {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error al abrir el enlace: $rawValue")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No se pudo interpretar el enlace: $rawValue")),
      );
    }

    Navigator.pop(context); // ✅ cerrar escáner después de procesar
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Escanear código QR")),
      body: MobileScanner(
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          if (barcodes.isNotEmpty) {
            final barcode = barcodes.first;
            _handleScan(context, barcode.rawValue);
          }
        },
      ),
    );
  }
}
