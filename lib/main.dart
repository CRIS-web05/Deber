import 'package:flutter/material.dart';

void main() {
  runApp(const SafeWalkApp());
}

class SafeWalkApp extends StatelessWidget {
  const SafeWalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SafeWalk EC',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const LoginPage(),
    );
  }
}

////////////////////////
/// LOGIN
////////////////////////
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shield, size: 100, color: Colors.indigo),

            const SizedBox(height: 20),

            const Text(
              "SafeWalk EC",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            const TextField(
              decoration: InputDecoration(labelText: "Correo"),
            ),

            const TextField(
              obscureText: true,
              decoration: InputDecoration(labelText: "Contraseña"),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text("Ingresar"),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////
/// HOME PRINCIPAL
////////////////////////
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mapa Seguro"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Text(
              "¿A dónde quieres ir hoy?",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text("Ver mapa seguro"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MapPage()),
                );
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.report),
              label: const Text("Reportar incidente"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReportPage()),
                );
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.warning),
              label: const Text("SOS Emergencia"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("⚠️ Alerta enviada a contactos de emergencia"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////
/// MAPA (mockup)
////////////////////////
class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mapa Seguro")),
      body: const Center(
        child: Icon(Icons.map, size: 150, color: Colors.grey),
      ),
    );
  }
}

////////////////////////
/// REPORTAR INCIDENTE
////////////////////////
class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reportar Incidente")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: "Descripción del incidente",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Enviar reporte"),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Reporte enviado correctamente")),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}