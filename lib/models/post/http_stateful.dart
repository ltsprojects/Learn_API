import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpStateful {
  String? id;
  String? name;
  String? job;
  String? createdAt;

  HttpStateful({this.id, this.name, this.job, this.createdAt});

  static Future<HttpStateful?> ConnectAPI(String name, String job) async {
    // Uri url = Uri.parse("https://reqres.in/api/users");
    Uri url = Uri.parse("https://jsonplaceholder.typicode.com/users");

    try {
      var hasilResponse = await http.post(
        url,
        body: json.encode({
          "name": name,
          "username": job,
          "email": "${name.toLowerCase().replaceAll('', '')}@example.com",
        }),
        headers: {"Content-Type": "application/json"},
      );

      print("Status Code: ${hasilResponse.statusCode}");
      print("Response Body: ${hasilResponse.body}");

      if (hasilResponse.statusCode == 201) {
        var data = json.decode(hasilResponse.body);
        return HttpStateful(
          id: data["id"]?.toString(),
          name: data["name"],
          job: data["username"],
          createdAt: DateTime.now().toIso8601String(),
        );
      } else {
        print("ERROR: Status code ${hasilResponse.statusCode}");
      }
    } catch (e) {
      print("Error : $e");
    }
    return null;
  }
}
