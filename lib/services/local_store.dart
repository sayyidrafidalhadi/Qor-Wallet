import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

class LocalStore {
  Future<File> _file(String name) async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$name.json');
  }

  Future<List<Map<String, dynamic>>> read(String name) async {
    final f = await _file(name);
    if (!await f.exists()) return [];
    final raw = await f.readAsString();
    if (raw.trim().isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  Future<void> write(String name, List<Map<String, dynamic>> data) async {
    final f = await _file(name);
    await f.writeAsString(jsonEncode(data));
  }
}
EOF