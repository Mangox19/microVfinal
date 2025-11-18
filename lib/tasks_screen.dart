import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final _montoCtrl = TextEditingController();
  Cliente? _selectedClient;

  void _addSolicitud() {
    if (_selectedClient == null || _montoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complete todos los campos")),
      );
      return;
    }

    SolicitudService.instance.add(
      Solicitud(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        dniCliente: _selectedClient!.dni,
        nombreCliente: _selectedClient!.nombre,
        estado: "Pendiente",
        monto: double.parse(_montoCtrl.text),
      ),
    );

    _montoCtrl.clear();
    setState(() => _selectedClient = null);
  }

  @override
  Widget build(BuildContext context) {
    final solicitudes = SolicitudService.instance.getAll();
    final clientes = ClienteService.instance.getAll();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Solicitudes"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // CONTENEDOR FORMULARIO
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  DropdownButtonFormField<Cliente>(
                    decoration: const InputDecoration(
                      labelText: "Seleccionar Cliente",
                      prefixIcon: Icon(Icons.people),
                      border: OutlineInputBorder(),
                    ),
                    items: clientes
                        .map((c) => DropdownMenuItem(
                              value: c,
                              child: Text("${c.nombre} (${c.dni})"),
                            ))
                        .toList(),
                    value: _selectedClient,
                    onChanged: (v) => setState(() => _selectedClient = v),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _montoCtrl,
                    decoration: const InputDecoration(
                      labelText: "Monto solicitado",
                      prefixIcon: Icon(Icons.monetization_on),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A1D57),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _addSolicitud,
                      child: const Text("Registrar", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // LISTADO SOLICITUDES
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Solicitudes registradas",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
              ),
            ),
            const SizedBox(height: 10),

            ...solicitudes.map((s) => _cardSolicitud(s)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _cardSolicitud(Solicitud s) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.assignment, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.nombreCliente,
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade900)),
                Text("Monto: S/ ${s.monto}",
                    style: const TextStyle(fontSize: 14, color: Colors.black87)),
                Text("Estado: ${s.estado}",
                    style: TextStyle(fontSize: 14, color: Colors.orange.shade700)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        ],
      ),
    );
  }
}
