import 'package:flutter/material.dart';
import 'scanner_page.dart';
import 'historial.dart';
import 'resultado.dart';
import 'generador_page.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        54,
        54,
        54,
      ), // ✅ Fondo gris acero
      appBar: AppBar(
        title: const Text("Pantalla de inicio"),
        backgroundColor: const Color.fromARGB(255, 75, 75, 76),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Bienvenido al lector de códigos QR",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white, 
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Botón: Escanear QR
            _buildButton(
              context,
              label: "Escanear Código QR",
              icon: Icons.qr_code_scanner,
              color: Colors.blueAccent,
              destination: const ScannerPage(),
            ),

            const SizedBox(height: 20),

            // Botón: Ver historial
            _buildButton(
              context,
              label: "Ver historial",
              icon: Icons.history,
              color: Colors.green,
              destination: const HistorialPage(),
            ),

            const SizedBox(height: 20),

            // Botón: Generar QR
            _buildButton(
              context,
              label: "Generar código QR",
              icon: Icons.qr_code_2,
              color: const Color.fromARGB(255, 73, 238, 64),
              destination: const GeneradorPage(),
            ),

            const SizedBox(height: 20),

            // Botón: QR guardados
            _buildButton(
              context,
              label: "QR Guardados",
              icon: Icons.article_outlined,
              color: const Color.fromARGB(255, 78, 57, 132),
              destination: const ResultadoPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    required Widget destination,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 60),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero, 
        ),
      ),
      icon: Icon(icon, size: 30),
      label: Text(label, style: const TextStyle(fontSize: 18)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
    );
  }
}
