import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'models.dart';
import 'services.dart';



class DetalleClienteScreen extends StatefulWidget {
  final Cliente cliente;

  const DetalleClienteScreen({super.key, required this.cliente});

  @override
  State<DetalleClienteScreen> createState() => _DetalleClienteScreenState();
}

class _DetalleClienteScreenState extends State<DetalleClienteScreen> {
  @override
  Widget build(BuildContext context) {
    final solicitudes = SolicitudService.instance.getAll()
        .where((s) => s.dniCliente == widget.cliente.dni)
        .toList();

    final pagos = PagoService.instance.getAll()
        .where((p) => solicitudes.any((s) => s.id == p.idSolicitud))
        .toList();

    final totalSolicitado = solicitudes.fold(0.0, (t, s) => t + s.monto);
    final totalPagado = solicitudes.fold(0.0, (t, s) => t + s.montoPagado);
    final totalRestante = totalSolicitado - totalPagado;

    double progreso = totalSolicitado == 0 ? 0.0 : totalPagado / totalSolicitado;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Perfil del Cliente"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ------------------- TITULO & INFO -------------------
              Container(
                padding: const EdgeInsets.all(20),
                decoration: _cardStyle(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.cliente.nombre,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text("DNI: ${widget.cliente.dni}", style: const TextStyle(fontSize: 17)),
                    if (widget.cliente.contacto != null)
                      Text("Teléfono: ${widget.cliente.contacto}"),
                    if (widget.cliente.direccion != null)
                      Text("Dirección: ${widget.cliente.direccion}"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------- GRÁFICO CIRCULAR -------------------
              Container(
                decoration: _cardStyle(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Progreso de Pago",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 12),
                    
                    SizedBox(
                      height: 220,
                      child: PieChart(
                        PieChartData(
                          centerSpaceRadius: 48,
                          sections: [
                            PieChartSectionData(
                              value: totalPagado,
                              title: "Pagado",
                              color: Colors.green,
                              radius: 60,
                            ),
                            PieChartSectionData(
                              value: totalRestante < 0 ? 0 : totalRestante,
                              title: "Deuda",
                              color: Colors.red,
                              radius: 60,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text("Pagado: S/ ${totalPagado.toStringAsFixed(2)}"),
                    Text("Restante: S/ ${totalRestante.toStringAsFixed(2)}"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------- GRÁFICO DE BARRAS PAGOS -------------------
              Container(
                decoration: _cardStyle(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Historial de Pagos",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: 250,
                      child: BarChart(
                        BarChartData(
                          borderData: FlBorderData(show: false),
                          barGroups: pagos.asMap().entries.map((entry) {
                            final i = entry.key;
                            final e = entry.value;
                            return BarChartGroupData(
                              x: i,
                              barRods: [
                                BarChartRodData(
                                  toY: e.monto,
                                  color: Colors.indigo,
                                  width: 16,
                                )
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10)],
    );
  }
}
