import 'package:flutter/material.dart';
// import 'package:learn_api/models/get/http_stateful.dart';
import '../../models/post/http_stateful.dart';


class HomeStateful extends StatefulWidget {
  @override
  _HomeStatefulState createState() => _HomeStatefulState();
}

class _HomeStatefulState extends State<HomeStateful> {
  HttpStateful? data;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("POST - STATEFUL")),
      body: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              child: Text(
                "ID : ${data?.id ?? "Belum ada data"}",
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 20),
            FittedBox(
              child: Text(
                "Name : ${data?.name ?? "Belum ada data"}",
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 20),
            FittedBox(
              child: Text(
                "Job : ${data?.job ?? "Belum ada data"}",
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 20),
            FittedBox(
              child: Text(
                "Created At : ${data?.createdAt ?? "Belum ada data"}",
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 100),
            OutlinedButton(
              onPressed: () async {
                var hasil = await HttpStateful.ConnectAPI(
                  "Tegar",
                  "Front End Developer",
                );
                print("Hasil API: $hasil");
                if (hasil != null) {
                  print("ID: ${hasil.id}");
                  print("Name: ${hasil.name}");
                  print("Job: ${hasil.job}");
                  print("CreatedAt: ${hasil.createdAt}");
                } else {
                  print("Hasil null - cek log di atas untuk detail error");
                }

                setState(() {
                  data = hasil;
                });
              },
              child: Text("POST DATA", style: TextStyle(fontSize: 25)),
            ),
          ],
        ),
      ),
    );
  }
}
