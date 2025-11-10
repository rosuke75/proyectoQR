import 'package:flutter/material.dart';

class HistorialPage extends StatefulWidget {
  const HistorialPage({super.key});

  @override
  State<HistorialPage> createState() => _HistorialPageState();
}

class _HistorialPageState extends State<HistorialPage> {
  // Lista simulada con historial de escaneos (puedes reemplazar por datos reales)
  List<Map<String, String>> historial = [
    {"valor": "https://flutter.dev", "fecha": "08/11/2025 - 10:15"},
    {"valor": "Texto: Hola Mundo", "fecha": "08/11/2025 - 10:10"},
    {"valor": "https://openai.com", "fecha": "08/11/2025 - 09:55"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Historial de escaneos"),
        backgroundColor: Colors.blueAccent,
      ),
      body: historial.isEmpty
          ? const Center(
              child: Text(
                "Aún no tienes registros de escaneos.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: historial.length,
              itemBuilder: (context, index) {
                final item = historial[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.history, color: Colors.blueAccent),
                    title: Text(item["valor"]!),
                    subtitle: Text("Escaneado el: ${item["fecha"]}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          historial.removeAt(index);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Elemento eliminado del historial"),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        child: const Icon(Icons.delete_forever),
        onPressed: () {
          setState(() {
            historial.clear();
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Historial borrado correctamente"),
              duration: Duration(seconds: 2),
            ),
          );
        },
      ),
    );
  }
}
