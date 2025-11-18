import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> generarPDF({
  required double monto,
  required double tasa,
  required int meses,
  required double cuotaMensual,
  required List<Map<String, dynamic>> tabla,
  required BuildContext context,
}) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      build: (pw.Context context) => [
        pw.Text("CONFIAZA MICROFINANCIERA",
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 10),
        pw.Text("Reporte de Simulación de Préstamo", style: pw.TextStyle(fontSize: 16)),
        pw.Divider(),

        pw.Text("Monto solicitado: S/ $monto"),
        pw.Text("Tasa anual: $tasa%"),
        pw.Text("Meses: $meses"),
        pw.Text("Cuota mensual: S/ ${cuotaMensual.toStringAsFixed(2)}"),
        pw.SizedBox(height: 10),
        pw.Divider(),

        pw.Text("Tabla de Amortización", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
        pw.Table.fromTextArray(
          headers: ["N°", "Cuota", "Interés", "Amort", "Saldo"],
          data: tabla.map((e) => [
            "${e['n']}",
            "S/ ${e['cuota'].toStringAsFixed(2)}",
            "S/ ${e['interes'].toStringAsFixed(2)}",
            "S/ ${e['amort'].toStringAsFixed(2)}",
            "S/ ${e['saldo'].toStringAsFixed(2)}",
          ]).toList(),
          cellAlignments: {
            0: pw.Alignment.center,
            1: pw.Alignment.centerRight,
            2: pw.Alignment.centerRight,
            3: pw.Alignment.centerRight,
            4: pw.Alignment.centerRight,
          },
        ),
      ],
    ),
  );

  await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
}
