import 'dart:io';
import 'package:csv/csv.dart';

class CSVExport {
  static String encode(List<Map<String, dynamic>> list) {
    final rows = <List<dynamic>>[];
    rows.add(['id', 'title', 'amount', 'date', 'category', 'isIncome', 'recurring']);
    for (final m in list) {
      rows.add([m['id'], m['title'], m['amount'], m['date'], m['category'], m['isIncome'], m['recurring']]);
    }
    return const ListToCsvConverter().convert(rows);
  }

  static Future<void> saveToFile(String csv, String path) async {
    final file = File(path);
    await file.writeAsString(csv);
  }
}
