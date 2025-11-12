import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/post/https_provider.dart';

class HomeProvider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HttpProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("POST - PROVIDER")),
      body: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("ID : ${provider.getId}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text("Name : ${provider.getName}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text("Job : ${provider.getJob}", style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text("Created At : ${provider.getCreatedAt}",
                style: TextStyle(fontSize: 20)),
            SizedBox(height: 100),
            OutlinedButton(
              onPressed: () {
                provider.ConnectAPI("Tegar", "Front End Developer");
              },
              child: Text("POST DATA", style: TextStyle(fontSize: 25)),
            ),
          ],
        ),
      ),
    );
  }
}
