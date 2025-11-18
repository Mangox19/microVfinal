import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';
import 'clients_screen.dart';
import 'tasks_screen.dart';
import 'payments_screen.dart';
import 'savings_screen.dart';
import 'support_screen.dart';
import 'loan_simulator_screen.dart';


class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final clientes = ClienteService.instance.getAll();
    final solicitudes = SolicitudService.instance.getAll();
    final ahorros = AhorroService.instance.getAll();
    final pagos = PagoService.instance.getAll();

    final totalAhorros = ahorros.fold(0.0, (s, a) => s + a.monto);
    final totalPagos = pagos.fold(0.0, (s, p) => s + p.monto);

    final totalSolicitudesMonto = solicitudes.fold(0.0, (s, x) => s + x.monto);
    final totalPagadoSolicitudes = solicitudes.fold(0.0, (s, x) => s + x.montoPagado);

    final saldoDisponible = totalAhorros - (totalSolicitudesMonto - totalPagadoSolicitudes);
    final progreso = totalSolicitudesMonto == 0 ? 0 : totalPagadoSolicitudes / totalSolicitudesMonto;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Panel Principal"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ---------------- SALDO DISPONIBLE ----------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0A1D57), Color(0xFF1E3A8A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Saldo Disponible", style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 6),
                  Text(
                    "S/ ${saldoDisponible.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ------------- METRICAS RAPIDAS -----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _metricCard("Clientes", "${clientes.length}", Icons.people),
                _metricCard("Solicitudes", "${solicitudes.length}", Icons.assignment),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _metricCard("Ahorros", "S/ ${totalAhorros.toStringAsFixed(0)}", Icons.savings),
                _metricCard("Pagos", "S/ ${totalPagos.toStringAsFixed(0)}", Icons.payments),
              ],
            ),

            const SizedBox(height: 20),

            // ----------------- PROGRESO DE PAGO -------------------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Progreso de pagos", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17)),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progreso.clamp(0, 1).toDouble(),
                    backgroundColor: Colors.grey.shade300,
                    color: const Color(0xFF0A1D57),
                    minHeight: 10,
                  ),
                  const SizedBox(height: 8),
                  Text("${(progreso * 100).toStringAsFixed(1)}% completado"),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ------------------ GRID DE ACCESOS -------------------
            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              crossAxisCount: 3,
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              children: [
                _menuBtn(context, "Clientes", Icons.people, const ClientsScreen()),
                _menuBtn(context, "Solicitudes", Icons.assignment, const TasksScreen()),
                _menuBtn(context, "Pagos", Icons.payments, const PaymentsScreen()),
                _menuBtn(context, "Ahorros", Icons.savings, const SavingsScreen()),
                _menuBtn(context, "Soporte", Icons.support_agent, const SupportScreen()),
                _menuBtn(context, "Simulador", Icons.calculate, const LoanSimulatorScreen()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: const Color(0xFF0A1D57)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _menuBtn(BuildContext context, String label, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: const Color(0xFF0A1D57)),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
