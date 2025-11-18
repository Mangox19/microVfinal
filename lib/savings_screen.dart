import 'package:flutter/material.dart';
import 'models.dart';
import 'services.dart';

class SavingsScreen extends StatefulWidget {
  const SavingsScreen({super.key});

  @override
  State<SavingsScreen> createState() => _SavingsScreenState();
}

class _SavingsScreenState extends State<SavingsScreen> {
  final _montoCtrl = TextEditingController();

  void _addAhorro() {
    if (_montoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingrese un monto válido")),
      );
      return;
    }

    AhorroService.instance.add(
      Ahorro(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        monto: double.parse(_montoCtrl.text),
        fecha: DateTime.now(),
      ),
    );

    _montoCtrl.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final ahorros = AhorroService.instance.getAll();
    final total = ahorros.fold(0.0, (sum, a) => sum + a.monto);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Ahorros"),
        backgroundColor: const Color(0xFF0A1D57),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🎯 TARJETA DE FORMULARIO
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
                  TextField(
                    controller: _montoCtrl,
                    decoration: const InputDecoration(
                      labelText: "Monto a guardar",
                      prefixIcon: Icon(Icons.savings),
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
                      onPressed: _addAhorro,
                      child: const Text("Guardar Ahorro", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 📊 TOTAL
            Text("Total Ahorrado: S/ ${total.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),

            // 📜 LISTA DE MOVIMIENTOS
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Historial de movimientos",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
              ),
            ),
            const SizedBox(height: 10),

            ...ahorros.map((a) => _cardAhorro(a)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _cardAhorro(Ahorro a) {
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
            child: const Icon(Icons.add, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("S/ ${a.monto.toStringAsFixed(2)}",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade900)),
                Text(a.fecha.toString().split(".")[0],
                    style: const TextStyle(fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
