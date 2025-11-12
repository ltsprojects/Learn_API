import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class HttpProvider with ChangeNotifier {
  String? id;
  String? name;
  String? job;
  String? createdAt;

  // getter agar bisa diakses dari ui
  String get getId => id ?? "Belum ada data";
  String get getName => name ?? "Belum ada data";
  String get getJob => job ??  "Belum ada data";
  String get getCreatedAt => createdAt ?? "Belum ada data";

  // method untuk POST API
  Future<void> ConnectAPI(String name, String job) async {
    // Uri url = Uri.parse("https://reqres.in/api/users");
    Uri url = Uri.parse("https://jsonplaceholder.typicode.com/users");

    try{
      var hasilResponse = await http.post(
        url, body: {"name": name, "job": job},
      );

      if (hasilResponse.statusCode == 201){
        var data = json.decode(hasilResponse.body);
        id = data["id"].toString();
        this.name = data["name"];
        this.job = data["job"];
        createdAt = data["createdAt"];

        notifyListeners();
      }else {
        print('Error Status Code: ${hasilResponse.statusCode}');
      }
    }catch (e){
      print("Error: $e");
    }
  }
}