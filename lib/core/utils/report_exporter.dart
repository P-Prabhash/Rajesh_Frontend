import 'report_exporter_stub.dart'
    if (dart.library.html) 'report_exporter_web.dart';

class ReportExporter {
  static void exportToCsv({
    required String reportTitle,
    required List<String> headers,
    required List<List<String>> rows,
  }) {
    final buffer = StringBuffer();
    buffer.writeln(headers.map((h) => '"$h"').join(','));

    for (final row in rows) {
      buffer.writeln(row.map((cell) => '"${cell.replaceAll('"', '""')}"').join(','));
    }

    final filename = '${reportTitle.toLowerCase().replaceAll(' ', '_')}_${DateTime.now().millisecondsSinceEpoch}.csv';
    saveFileWeb(buffer.toString(), filename, 'text/csv;charset=utf-8;');
  }

  static void printOrExportPdf({
    required String reportTitle,
    required String period,
    required List<String> headers,
    required List<List<String>> rows,
    required double totalAmount,
    required double totalWeight,
  }) {
    final htmlBuffer = StringBuffer();
    htmlBuffer.writeln('''
<!DOCTYPE html>
<html>
<head>
  <title>$reportTitle - RAJESH JEWELLERY</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; padding: 30px; color: #241A16; background-color: #ffffff; }
    .header { text-align: center; margin-bottom: 25px; border-bottom: 2px solid #C58A16; padding-bottom: 15px; }
    .company { font-size: 26px; font-weight: bold; color: #C58A16; text-transform: uppercase; letter-spacing: 1px; }
    .subtitle { font-size: 14px; color: #6F6258; margin-top: 4px; }
    .report-title { font-size: 20px; font-weight: bold; margin-top: 15px; color: #241A16; }
    .meta { font-size: 13px; color: #6F6258; margin-bottom: 20px; display: flex; justify-content: space-between; background: #FFF8ED; padding: 10px 16px; border-radius: 8px; border: 1px solid #EBD8B5; }
    table { width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 13px; }
    th { background-color: #C58A16; color: #ffffff; text-align: left; padding: 10px 12px; font-weight: 600; text-transform: uppercase; font-size: 11px; }
    td { padding: 9px 12px; border-bottom: 1px solid #EBD8B5; }
    tr:nth-child(even) { background-color: #FFF8ED; }
    .summary-box { margin-top: 25px; float: right; width: 320px; background: #FFF8ED; padding: 14px; border-radius: 8px; border: 1px solid #C58A16; }
    .summary-line { display: flex; justify-content: space-between; margin-bottom: 6px; font-size: 13px; }
    .summary-total { font-weight: bold; font-size: 15px; color: #96620A; border-top: 1px solid #C58A16; padding-top: 6px; }
    .footer { margin-top: 60px; text-align: center; font-size: 11px; color: #6F6258; border-top: 1px solid #EBD8B5; padding-top: 10px; }
  </style>
</head>
<body>
  <div class="header">
    <div class="company">RAJESH JEWELLERY</div>
    <div class="subtitle">Fine Gold, Silver & Diamond Ornaments | GSTIN: 33AAAAA0000A1Z5</div>
    <div class="report-title">$reportTitle Statement</div>
  </div>

  <div class="meta">
    <span><strong>Period:</strong> $period</span>
    <span><strong>Generated On:</strong> ${DateTime.now().toString().substring(0, 19)}</span>
  </div>

  <table>
    <thead>
      <tr>
        ${headers.map((h) => '<th>$h</th>').join('')}
      </tr>
    </thead>
    <tbody>
      ${rows.map((row) => '<tr>${row.map((cell) => '<td>$cell</td>').join()}</tr>').join('')}
    </tbody>
  </table>

  <div class="summary-box">
    <div class="summary-line"><span>Total Statement Weight:</span> <strong>${totalWeight.toStringAsFixed(2)} g</strong></div>
    <div class="summary-line summary-total"><span>Total Statement Amount:</span> <span>₹ ${totalAmount.toStringAsFixed(2)}</span></div>
  </div>

  <div style="clear: both;"></div>

  <div class="footer">
    This is an official computer-generated statement from Rajesh Jewellery Management Software.
  </div>

  <script>
    window.onload = function() { window.print(); };
  </script>
</body>
</html>
''');

    openPrintWindowWeb(htmlBuffer.toString());
  }
}
