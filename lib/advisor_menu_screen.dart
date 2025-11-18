import 'package:flutter/material.dart';
import 'services.dart';
import 'profile_screen.dart';

class AdvisorMenuScreen extends StatelessWidget {
  const AdvisorMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserService.instance.currentUser;

    return Scaffold(
      drawer: _buildDrawer(context, user?.nombreCompleto ?? "Asesor"),
      backgroundColor: const Color(0xFFE9EDF3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1D57),
        elevation: 0,
        title: const Text(
          "Menú del Asesor",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _header(user?.nombreCompleto ?? "Asesor"),

          const SizedBox(height: 10),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: ListView(
                children: [
                  _menuItem(context, "Clientes", "/clients", Icons.people),
                  const SizedBox(height: 14),
                  _menuItem(context, "Solicitudes", "/tasks", Icons.assignment),
                  const SizedBox(height: 14),
                  _menuItem(context, "Pagos", "/payments", Icons.attach_money),
                  const SizedBox(height: 14),
                  _menuItem(context, "Ahorros", "/savings", Icons.savings),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= HEADER MODERNO ==================
  Widget _header(String nombre) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A1D57), Color(0xFF152B74)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 58, color: Color(0xFF0A1D57)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Bienvenido $nombre",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Asesor Financiero",
            style: TextStyle(fontSize: 13, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ================= CARDS DE MENÚ ==================
  Widget _menuItem(BuildContext context, String title, String route, IconData icon) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(26),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1D57),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, size: 32, color: Colors.white),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }

  // ================= DRAWER ==================
  Drawer _buildDrawer(BuildContext context, String nombre) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 45),
            decoration: const BoxDecoration(
              color: Color(0xFF0A1D57),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 55, color: Color(0xFF0A1D57)),
                ),
                const SizedBox(height: 10),
                Text(
                  nombre,
                  style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text("Asesor Financiero", style: TextStyle(fontSize: 14, color: Colors.white70)),
              ],
            ),
          ),

          const SizedBox(height: 20),

          _drawerItem(Icons.person, "Perfil", () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
          }),

          _drawerItem(Icons.support_agent, "Soporte", () {
            Navigator.pushNamed(context, "/support");
          }),

          const Spacer(),
          const Divider(),
          _drawerItem(Icons.logout, "Cerrar Sesión", () {
            Navigator.pushReplacementNamed(context, "/login");
          }, color: Colors.red),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap, {Color color = Colors.black87}) {
    return ListTile(
      leading: Icon(icon, size: 26, color: color),
      title: Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: color)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
