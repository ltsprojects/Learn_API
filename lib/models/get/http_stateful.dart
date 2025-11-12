import 'dart:convert';
import 'package:http/http.dart' as http;

class GetService {
  Future<Map<String, dynamic>?> getUser() async {
    final url = Uri.parse('https://reqres.in/api/users/2');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      // ubah JSON ke Map Dart
      final data = json.decode(response.body);
      return data['data']; // hanya bagian "data" dari JSON
    } else {
      print('Gagal ambil data: ${response.statusCode}');
      return null;
    }
  }
}
