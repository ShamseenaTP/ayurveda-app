import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

class PdfViewScreen extends StatelessWidget {
  final Uint8List pdfBytes;

  const PdfViewScreen({super.key, required this.pdfBytes});

  Future<void> downloadPdf() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/my_downloaded_pdf.pdf");
    await file.writeAsBytes(pdfBytes);
    OpenFilex.open(file.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(icon: const Icon(Icons.download), onPressed: downloadPdf),
        ],
      ),
      body: PdfPreview(build: (format) => pdfBytes),
    );
  }
}
