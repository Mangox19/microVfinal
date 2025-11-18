import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';

class DetalleSolicitudScreen extends StatefulWidget {
  final Solicitud solicitud;

  const DetalleSolicitudScreen({super.key, required this.solicitud});

  @override
  State<DetalleSolicitudScreen> createState() => _DetalleSolicitudScreenState();
}

class _DetalleSolicitudScreenState extends State<DetalleSolicitudScreen> {
  final _pagoCtrl = TextEditingController();

  void _registrarPago() {
    final monto = double.tryParse(_pagoCtrl.text) ?? 0.0;
    if (monto <= 0) return;

    PagoService.instance.add(
      Pago(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        idSolicitud: widget.solicitud.id,
        monto: monto,
        fecha: DateTime.now(),
      ),
    );

    widget.solicitud.montoPagado += monto;
    SolicitudService.instance.refresh();

    _pagoCtrl.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final deudaRestante = widget.solicitud.monto - widget.solicitud.montoPagado;
    final progreso = widget.solicitud.monto == 0
        ? 0.0
        : widget.solicitud.montoPagado / widget.solicitud.monto;

    final pagos = PagoService.instance.getAll().where((p) => p.idSolicitud == widget.solicitud.id).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Detalle de Solicitud"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10)
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.solicitud.nombreCliente,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("DNI: ${widget.solicitud.dniCliente}",
                        style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 10),
                    Text("Monto total: S/ ${widget.solicitud.monto.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 18)),
                    Text("Pagado: S/ ${widget.solicitud.montoPagado.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 18)),
                    Text("Deuda restante: S/ ${deudaRestante.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 14),
                    LinearProgressIndicator(
                      value: progreso.clamp(0.0, 1.0).toDouble(),
                      minHeight: 12,
                      backgroundColor: Colors.grey.shade300,
                      color: const Color(0xFF0A1D57),
                    ),
                    const SizedBox(height: 6),
                    Text("${(progreso * 100).toStringAsFixed(1)}% Completado"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _pagoCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Monto del Pago",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _registrarPago,
                        child: const Text("Registrar Pago"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Historial de Pagos",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: pagos.length,
                itemBuilder: (_, i) {
                  final p = pagos[i];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.payments),
                      title: Text("S/ ${p.monto.toStringAsFixed(2)}"),
                      subtitle: Text(p.fecha.toString()),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
