import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HistorialPage extends StatelessWidget {
  const HistorialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Historial de escaneos"),
        backgroundColor: Colors.blueAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('codigosQR')
            .orderBy('fecha', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "Aún no tienes registros de escaneos.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final item = docs[index];
              final contenido = item['contenido'];
              final fecha = (item['fecha'] as Timestamp).toDate();
              final imagenURL = item['imagenURL'];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: imagenURL != null
                      ? Image.network(
                          imagenURL,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.qr_code, color: Colors.blueAccent),
                  title: Text(contenido),
                  subtitle: Text("Escaneado el: ${fecha.toLocal()}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () async {
                      await item.reference.delete();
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
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        child: const Icon(Icons.delete_forever),
        onPressed: () async {
          final snapshots = await FirebaseFirestore.instance
              .collection('codigosQR')
              .get();

          for (var doc in snapshots.docs) {
            await doc.reference.delete();
          }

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
