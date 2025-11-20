import 'package:flutter/material.dart';
import 'scanner_page.dart';
import 'historial.dart';
import 'resultado.dart';
import 'generador_page.dart';
import 'perfil_page.dart';
import 'en_construccion_page.dart';

class InicioPage extends StatelessWidget {
  final String userEmail;

  const InicioPage({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 54, 54),
      appBar: AppBar(
        title: const Text("Pantalla de inicio"),
        backgroundColor: const Color.fromARGB(255, 75, 75, 76),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),

      drawer: Drawer(
        child: Container(
          color: Colors.yellow[100],
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Colors.yellow),
                accountName: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerfilPage(
                          nombre: "Usuario",
                          correo: userEmail,
                        ),
                      ),
                    );
                  },
                  child: const Text("Usuario"),
                ),
                accountEmail: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerfilPage(
                          nombre: "Usuario",
                          correo: userEmail,
                        ),
                      ),
                    );
                  },
                  child: Text(userEmail),
                ),
                currentAccountPicture: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerfilPage(
                          nombre: "Usuario",
                          correo: userEmail,
                        ),
                      ),
                    );
                  },
                  child: const CircleAvatar(
                    backgroundImage: AssetImage('images/monito.jpg'),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Inicio"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.search),
                title: const Text("Buscar"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const EnConstruccionPage(titulo: "Buscar"),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text("Notificaciones"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const EnConstruccionPage(titulo: "Notificaciones"),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Configuración"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const EnConstruccionPage(titulo: "Configuración"),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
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
            _buildButton(
              context,
              label: "Escanear Código QR",
              icon: Icons.camera_alt,
              color: Colors.blueAccent,
              destination: ScannerPage(),
            ),
            const SizedBox(height: 20),
            _buildButton(
              context,
              label: "Ver historial",
              icon: Icons.history,
              color: Colors.green,
              destination: const HistorialPage(),
            ),
            const SizedBox(height: 20),
            _buildButton(
              context,
              label: "Generar código QR",
              icon: Icons.qr_code_2,
              color: const Color.fromARGB(255, 73, 238, 64),
              destination: const GeneradorPage(),
            ),
            const SizedBox(height: 20),
            _buildButton(
              context,
              label: "QR Guardados",
              icon: Icons.article_outlined,
              color: const Color.fromARGB(255, 78, 57, 132),
              destination: ResultadoPage(),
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
