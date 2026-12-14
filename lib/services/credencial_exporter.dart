import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../core/constants/app_config.dart';
import '../models/credencial.dart';

/// Exporta la credencial a PNG o PDF en tamaño carnet (85,6 x 54 mm).
class CredencialExporter {
  CredencialExporter._();

  static PdfPageFormat _formato(Credencial c) {
    const mm = PdfPageFormat.mm;
    final ancho = c.esVertical ? CarnetSize.mmCorto : CarnetSize.mmLargo;
    final alto = c.esVertical ? CarnetSize.mmLargo : CarnetSize.mmCorto;
    return PdfPageFormat(ancho * mm, alto * mm, marginAll: 0);
  }

  /// Captura el widget como PNG de alta resolución (~380 dpi).
  static Future<Uint8List> capturarPng(GlobalKey key,
      {double pixelRatio = 3.5}) async {
    final boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }

  static Future<Uint8List> _generarPdf(Uint8List png, Credencial c) async {
    final doc = pw.Document();
    final imagen = pw.MemoryImage(png);
    doc.addPage(
      pw.Page(
        pageFormat: _formato(c),
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.FullPage(
          ignoreMargins: true,
          child: pw.Image(imagen, fit: pw.BoxFit.fill),
        ),
      ),
    );
    return doc.save();
  }

  /// Guarda o comparte el PDF con las medidas exactas del carnet.
  static Future<void> descargarPdf(GlobalKey key, Credencial c) async {
    final png = await capturarPng(key);
    final pdf = await _generarPdf(png, c);
    await Printing.sharePdf(bytes: pdf, filename: '${c.nombreArchivo}.pdf');
  }

  /// Abre el diálogo de impresión del sistema.
  static Future<void> imprimir(GlobalKey key, Credencial c) async {
    final png = await capturarPng(key);
    final pdf = await _generarPdf(png, c);
    await Printing.layoutPdf(
      name: c.nombreArchivo,
      format: _formato(c),
      onLayout: (_) async => pdf,
    );
  }

  static Future<void> compartirPng(GlobalKey key, Credencial c) async {
    final png = await capturarPng(key);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${c.nombreArchivo}.png');
    await file.writeAsBytes(png);
    await Share.shareXFiles([XFile(file.path)], text: 'Credencial de ${c.nombre}');
  }
}
