import 'package:flutter/material.dart';
import 'dart:math';
import 'pdf_generator.dart';

class LoanSimulatorScreen extends StatefulWidget {
  const LoanSimulatorScreen({super.key});

  @override
  State<LoanSimulatorScreen> createState() => _LoanSimulatorScreenState();
}

class _LoanSimulatorScreenState extends State<LoanSimulatorScreen> {
  final _montoCtrl = TextEditingController();
  final _tasaCtrl = TextEditingController();
  final _mesesCtrl = TextEditingController();

  List<Map<String, dynamic>> tabla = [];
  double cuotaMensual = 0.0;
  bool calculado = false;

  void _simular() {
    final double P = double.tryParse(_montoCtrl.text) ?? 0.0;
    final double tasaAnual = double.tryParse(_tasaCtrl.text) ?? 0.0;
    final int n = int.tryParse(_mesesCtrl.text) ?? 0;

    if (P <= 0 || tasaAnual <= 0 || n <= 0) return;

    final double i = tasaAnual / 100 / 12;
    final double cuota = P * (i * pow(1 + i, n)) / (pow(1 + i, n) - 1);

    List<Map<String, dynamic>> temp = [];
    double saldo = P;

    for (int k = 1; k <= n; k++) {
      double interes = saldo * i;
      double amort = cuota - interes;
      saldo -= amort;

      temp.add({
        "n": k,
        "cuota": cuota,
        "interes": interes,
        "amort": amort,
        "saldo": max(saldo, 0),
      });
    }

    setState(() {
      cuotaMensual = cuota;
      tabla = temp;
      calculado = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Simulador de Préstamo"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _input("Monto solicitado", _montoCtrl),
              const SizedBox(height: 12),
              _input("Tasa anual %", _tasaCtrl),
              const SizedBox(height: 12),
              _input("Meses", _mesesCtrl),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _simular,
                  child: const Text("Calcular"),
                ),
              ),
              const SizedBox(height: 20),

              if (calculado) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text("Cuota Mensual", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        "S/ ${cuotaMensual.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0A1D57)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Generar PDF"),
                    onPressed: () => generarPDF(
                      monto: double.parse(_montoCtrl.text),
                      tasa: double.parse(_tasaCtrl.text),
                      meses: int.parse(_mesesCtrl.text),
                      cuotaMensual: cuotaMensual,
                      tabla: tabla,
                      context: context,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text("Tabla de Amortización", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tabla.length,
                  itemBuilder: (_, i) {
                    final fila = tabla[i];
                    return Card(
                      child: ListTile(
                        title: Text("Cuota ${fila['n']}  -  S/ ${fila['cuota'].toStringAsFixed(2)}"),
                        subtitle: Text(
                          "Interés: S/${fila['interes'].toStringAsFixed(2)}   Amort: S/${fila['amort'].toStringAsFixed(2)}\nSaldo: S/${fila['saldo'].toStringAsFixed(2)}"
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController ctrl) {
    return TextField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
    );
  }
}
