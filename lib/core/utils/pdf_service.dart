import 'dart:typed_data';
import 'package:ayurvedha/data/models/patient_list_model.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  Future<Uint8List> generatePdf(Patient patient) async {
    final pdf = pw.Document();
    final bgImage = pw.MemoryImage(
      (await rootBundle.load(
        'assets/images/logo_blur.png',
      )).buffer.asUint8List(),
    );
    final logoImage = pw.MemoryImage(
      (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List(),
    );
    final font = pw.Font.ttf(
      await rootBundle.load("assets/fonts/Poppins-Regular.ttf"),
    );
    final signatureImage = pw.MemoryImage(
      (await rootBundle.load(
        'assets/images/signature.jpg',
      )).buffer.asUint8List(),
    );

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          buildBackground: (context) {
            return pw.FullPage(
              ignoreMargins: true,
              child: pw.Center(
                child: pw.Image(
                  bgImage,
                  width: 600,
                  height: 600,
                  fit: pw.BoxFit.contain,
                ),
              ),
            );
          },
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                children: [
                  pw.Image(
                    logoImage,
                    width: 100,
                    height: 100,
                    fit: pw.BoxFit.contain,
                  ),
                  pw.Spacer(),
                  pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.end,
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        "KUMARAKOM",
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 7),
                      pw.Text(
                        "Cheepunkal P.O, Kumarakom, Kottayam, Kerala - 686563",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.grey,
                        ),
                      ),
                      pw.SizedBox(height: 7),
                      pw.Text(
                        "e-mail: unknown@gmail.com",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.grey,
                        ),
                      ),
                      pw.SizedBox(height: 7),
                      pw.Text(
                        "Mob: +91 98765432101 + 91 9786543210",
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColors.grey,
                        ),
                      ),
                      pw.SizedBox(height: 7),
                      pw.Text(
                        "GST No: 32AABCU9603R1ZW",
                        style: pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 10),
              pw.Divider(color: PdfColors.grey300, thickness: 1),
              pw.SizedBox(height: 10),
              pw.Text(
                "Patient Details",
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.green700,
                ),
              ),
              pw.SizedBox(height: 7),
              pw.Row(
                children: [
                  pw.Expanded(
                    flex: 8,
                    child: pw.Container(
                      child: pw.Column(
                        children: [
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Name",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 5)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.name}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 7),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Address",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 10)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.address}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 7),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Phone",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 10)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.phone}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  pw.Expanded(child: pw.SizedBox(width: 10)),
                  pw.Expanded(
                    flex: 8,
                    child: pw.Container(
                      child: pw.Column(
                        children: [
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Booked On",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 10)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.createdAt}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 7),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Treatment Date",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 10)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.dateNdTime}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 7),
                          pw.Row(
                            children: [
                              pw.Expanded(
                                flex: 6,
                                child: pw.Text(
                                  "Treatment Time",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                              ),
                              pw.Expanded(child: pw.SizedBox(width: 10)),
                              pw.Expanded(
                                flex: 4,
                                child: pw.Text(
                                  "${patient.dateNdTime}",
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 15),
              dashedDivider(
                dashWidth: 12,
                dashHeight: 0.5,
                dashSpace: 7,
                color: PdfColors.grey300,
              ),
              pw.SizedBox(height: 10),
              pw.Table(
                columnWidths: {
                  0: const pw.FlexColumnWidth(3),
                  1: const pw.FlexColumnWidth(1.5),
                  2: const pw.FlexColumnWidth(1),
                  3: const pw.FlexColumnWidth(1),
                  4: const pw.FlexColumnWidth(1.5),
                },
                children: [
                  pw.TableRow(
                    children: [
                      headerText("Treatment"),
                      headerText("Male"),
                      headerText("Female"),
                    ],
                  ),
                  ...(patient.patientDetailsSet != null &&
                          patient.patientDetailsSet!.isNotEmpty
                      ? patient.patientDetailsSet!.map((t) {
                          final male = int.tryParse(t.male ?? "0") ?? 0;
                          final female = int.tryParse(t.female ?? "0") ?? 0;
                          return tableRow(
                            t.treatmentName ?? "Unknown",
                            "$male",
                            "$female",
                            font: font,
                          );
                        }).toList()
                      : [
                          pw.TableRow(
                            children: [
                              pw.Text(
                                "No treatments added",
                                style: pw.TextStyle(color: PdfColors.red),
                              ),
                              pw.Text(""),
                              pw.Text(""),
                            ],
                          ),
                        ]),
                ],
              ),
              pw.SizedBox(height: 15),
              dashedDivider(
                dashWidth: 12,
                dashHeight: 0.5,
                dashSpace: 7,
                color: PdfColors.grey300,
              ),
              pw.SizedBox(height: 10),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Container(
                  width: 200,
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      summaryRow(
                        "Total Amount",
                        "₹${patient.totalAmount!.toStringAsFixed(2)}",
                        isBold: true,
                        font: font,
                      ),
                      pw.SizedBox(height: 6),
                      summaryRow(
                        "Discount",
                        "₹${patient.discountAmount!.toStringAsFixed(2)}",
                        font: font,
                      ),
                      pw.SizedBox(height: 6),
                      summaryRow(
                        "Advance",
                        "₹${patient.advanceAmount!.toStringAsFixed(2)}",
                        font: font,
                      ),
                      pw.SizedBox(height: 10),
                      dashedDivider(
                        dashWidth: 12,
                        dashHeight: 0.5,
                        dashSpace: 7,
                        color: PdfColors.grey300,
                      ),
                      pw.SizedBox(height: 10),
                      summaryRow(
                        "Balance",
                        "₹${patient.balanceAmount!.toStringAsFixed(2)}",
                        isBold: true,
                        font: font,
                      ),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(height: 25),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Text(
                      "Thank you for choosing us",
                      style: pw.TextStyle(
                        fontSize: 14,
                        color: PdfColors.green,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 6),
                    pw.Container(
                      width: 250,
                      child: pw.Text(
                        "Your well-being is our commitment, and we're honored "
                        "you've entrusted us with your health journey",
                        textAlign: pw.TextAlign.end,
                        style: pw.TextStyle(
                          fontSize: 9,
                          color: PdfColors.grey500,
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 12),
                    pw.Image(signatureImage, width: 100),
                  ],
                ),
              ),
              pw.Spacer(),
              footerSection(),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }
}

pw.Widget footerSection() {
  return pw.Container(
    padding: const pw.EdgeInsets.only(top: 6),
    child: pw.Column(
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        dashedDivider(
          dashWidth: 12,
          dashHeight: 0.5,
          dashSpace: 7,
          color: PdfColors.grey300,
        ),
        pw.SizedBox(height: 6),
        pw.Text(
          "Booking amount is non-refundable, and it's important to arrive "
          "on the allotted time for your treatment",
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
            fontSize: 10,
            color: PdfColors.grey400,
            fontStyle: pw.FontStyle.italic,
          ),
        ),
      ],
    ),
  );
}

pw.Widget summaryRow(
  String title,
  String amount, {
  bool isBold = false,
  pw.Font? font,
}) {
  return pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 11,
          fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
      pw.Text(
        amount,
        style: pw.TextStyle(
          fontSize: 11,
          font: font,
          fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    ],
  );
}

pw.TableRow tableRow(
  String treatment,
  String male,
  String female, {
  pw.Font? font,
}) {
  return pw.TableRow(
    children: [cellText(treatment), cellText(male), cellText(female)],
  );
}

pw.Widget cellText(String text, {pw.Font? font}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 5),
    child: pw.Text(
      text,
      style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700, font: font),
    ),
  );
}

pw.Widget headerText(String text) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 6),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColors.green,
        fontWeight: pw.FontWeight.bold,
        fontSize: 11,
      ),
    ),
  );
}

pw.Widget dashedDivider({
  double dashWidth = 6,
  double dashHeight = 0.5,
  double dashSpace = 4,
  PdfColor color = PdfColors.grey300,
}) {
  return pw.LayoutBuilder(
    builder: (context, constraints) {
      final boxWidth = constraints!.maxWidth;
      final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
      return pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: List.generate(dashCount, (_) {
          return pw.Container(
            width: dashWidth,
            height: dashHeight,
            color: color,
          );
        }),
      );
    },
  );
}
