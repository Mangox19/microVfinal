import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  final _montoCtrl = TextEditingController();
  Solicitud? _selectedSolicitud;

  void _addPago() {
    if (_selectedSolicitud == null || _montoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Seleccione solicitud y coloque el monto")),
      );
      return;
    }

    PagoService.instance.add(
      Pago(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        idSolicitud: _selectedSolicitud!.id,
        monto: double.parse(_montoCtrl.text),
        fecha: DateTime.now(),
      ),
    );

    _montoCtrl.clear();
    setState(() => _selectedSolicitud = null);
  }

  @override
  Widget build(BuildContext context) {
    final solicitudes = SolicitudService.instance.getAll();
    final pagos = PagoService.instance.getAll();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Pagos"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // FORMULARIO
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
                  DropdownButtonFormField<Solicitud>(
                    decoration: const InputDecoration(
                      labelText: "Seleccionar Solicitud",
                      prefixIcon: Icon(Icons.assignment),
                      border: OutlineInputBorder(),
                    ),
                    items: solicitudes
                        .map((s) => DropdownMenuItem(
                              value: s,
                              child: Text("${s.nombreCliente} — S/ ${s.monto}"),
                            ))
                        .toList(),
                    value: _selectedSolicitud,
                    onChanged: (v) => setState(() => _selectedSolicitud = v),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _montoCtrl,
                    decoration: const InputDecoration(
                      labelText: "Monto del pago",
                      prefixIcon: Icon(Icons.payments),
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
                      onPressed: _addPago,
                      child: const Text("Registrar Pago", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // LISTADO DE PAGOS
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Pagos realizados",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
              ),
            ),
            const SizedBox(height: 10),

            ...pagos.map(_cardPago).toList(),
          ],
        ),
      ),
    );
  }

  Widget _cardPago(Pago p) {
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
              color: Colors.green,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.attach_money, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Monto pagado: S/ ${p.monto}",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade900)),
                Text("Solicitud: ${p.idSolicitud}",
                    style: const TextStyle(fontSize: 14, color: Colors.black54)),
                Text(p.fecha.toString().split(".")[0],
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
