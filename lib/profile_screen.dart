import 'package:flutter/material.dart';
import 'services.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserService.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
        title: const Text("Perfil del Usuario"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // FOTO Y NOMBRE
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: const Color(0xFF0A1D57),
                    child: const Icon(Icons.person, size: 70, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user?.nombreCompleto ?? "",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    user?.username ?? "",
                    style: const TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    label: const Text("Editar Perfil"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // TARJETA ESTADÍSTICAS
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Resumen de Actividad",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _statItem(Icons.assignment, "Solicitudes", "12"),
                      _statItem(Icons.payments, "Pagos", "4"),
                      _statItem(Icons.savings, "Ahorros", "S/ 1500"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // OPCIONES
            Column(
              children: [
                _optionTile(Icons.lock, "Cambiar contraseña", () {}),
                _optionTile(Icons.settings, "Configuraciones", () {}),
                _optionTile(Icons.help_center, "Centro de ayuda", () {}),
                _optionTile(Icons.info, "Acerca de la app", () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionTile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo, size: 30),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: onTap,
      ),
    );
  }

  Widget _statItem(IconData icon, String label, String value) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.indigo.shade50,
          child: Icon(icon, size: 30, color: Colors.indigo),
        ),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }
}
