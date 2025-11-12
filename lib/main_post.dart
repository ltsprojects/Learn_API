import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/post/https_provider.dart';
// import '/models/post/http_stateful.dart';
import 'pages/post/home_provider.dart';

// void main() {
//   runApp(MyApp());
// }

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => HttpProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomeStateful(),
      // home: ChangeNotifierProvider(
      home: HomeProvider(),
      // ),
    );
  }
}
