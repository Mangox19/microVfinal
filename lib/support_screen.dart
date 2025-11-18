import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _mensajeCtrl = TextEditingController();
  String _prioridad = "Media";

  void _addTicket() {
    if (_mensajeCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Escriba su mensaje para soporte")),
      );
      return;
    }

    SoporteService.instance.add(
      TicketSoporte(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        mensaje: _mensajeCtrl.text.trim(),
        fecha: DateTime.now(),
        estado: "Abierto",
      ),
    );

    _mensajeCtrl.clear();
    setState(() {});
  }

  void _cambiarEstado(int index) {
    final ticket = SoporteService.instance.getAll()[index];
    final nuevoEstado = ticket.estado == "Abierto"
        ? "En proceso"
        : ticket.estado == "En proceso"
            ? "Resuelto"
            : "Abierto";

    SoporteService.instance.update(
      index,
      TicketSoporte(
        id: ticket.id,
        mensaje: ticket.mensaje,
        fecha: ticket.fecha,
        estado: nuevoEstado,
      ),
    );
    setState(() {});
  }

  Color _colorEstado(String estado) {
    switch (estado) {
      case "Abierto":
        return Colors.red;
      case "En proceso":
        return Colors.orange;
      case "Resuelto":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tickets = SoporteService.instance.getAll();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Soporte Técnico"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            // ------------------- FORM NUEVO TICKET -------------------
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _mensajeCtrl,
                    decoration: const InputDecoration(
                      labelText: "Describe tu problema",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 12),

                  // PRORIDAD
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Prioridad",
                      border: OutlineInputBorder(),
                    ),
                    value: _prioridad,
                    items: ["Alta", "Media", "Baja"].map((p) {
                      return DropdownMenuItem(value: p, child: Text(p));
                    }).toList(),
                    onChanged: (v) => setState(() => _prioridad = v ?? "Media"),
                  ),

                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text("Enviar Ticket"),
                      onPressed: _addTicket,
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0A1D57)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // -------------------- LISTA TICKETS --------------------
            Expanded(
              child: tickets.isEmpty
                  ? const Center(
                      child: Text("No hay tickets de soporte generados",
                          style: TextStyle(fontSize: 16)),
                    )
                  : ListView.builder(
                      itemCount: tickets.length,
                      itemBuilder: (_, i) {
                        final t = tickets[i];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(t.mensaje),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Fecha: ${t.fecha.toString().split(".")[0]}"),
                                Text("Estado: ${t.estado}",
                                    style: TextStyle(
                                        color: _colorEstado(t.estado ?? "Abierto"),
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                            trailing: const Icon(Icons.swap_horiz),
                            onTap: () => _cambiarEstado(i),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
