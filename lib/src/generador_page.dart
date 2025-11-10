import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GeneradorPage extends StatefulWidget {
  const GeneradorPage({super.key});

  @override
  State<GeneradorPage> createState() => _GeneradorPageState();
}

class _GeneradorPageState extends State<GeneradorPage> {
  final TextEditingController _controller = TextEditingController();
  String? _dataQR;

  Future<void> _guardarEnFirestore(String contenido) async {
    try {
      await FirebaseFirestore.instance.collection('codigosQR').add({
        'contenido': contenido,
        'fecha': Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ QR guardado en Firestore")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(" Error al guardar: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generar código QR"),
        backgroundColor: const Color.fromARGB(255, 55, 175, 153),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              "Escribe el texto o enlace que quieres convertir en QR:",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Contenido del QR",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 212, 187, 216),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.qr_code),
              label: const Text("Generar QR"),
              onPressed: () {
                setState(() {
                  _dataQR = _controller.text.trim();
                });
              },
            ),
            const SizedBox(height: 30),
            if (_dataQR != null && _dataQR!.isNotEmpty)
              Column(
                children: [
                  QrImageView(
                    data: _dataQR!,
                    size: 220,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Código generado:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(_dataQR!, textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 55, 175, 153),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text("Guardar QR"),
                    onPressed: () {
                      _guardarEnFirestore(_dataQR!);
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
