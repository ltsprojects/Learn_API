import 'package:flutter/material.dart';
import '../../models/get/http_stateful.dart';

class HomeStatefulGet extends StatefulWidget {
  const HomeStatefulGet({super.key});

  @override
  State<HomeStatefulGet> createState() => _HomeStatefulGetState();
}

class _HomeStatefulGetState extends State<HomeStatefulGet> {
  Map<String, dynamic>? user;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final result = await GetService().getUser();
    setState(() {
      user = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GET API (Stateful)')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : user == null
                ? const Text('Gagal memuat data')
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(user!['avatar']),
                        radius: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${user!['first_name']} ${user!['last_name']}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(user!['email']),
                    ],
                  ),
      ),
    );
  }
}
