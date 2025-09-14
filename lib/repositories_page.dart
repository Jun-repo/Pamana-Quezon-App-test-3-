import 'package:flutter/material.dart';

class RepositoriesPage extends StatelessWidget {
  const RepositoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Repositories")),
      body: const Center(
        child: Text("Welcome to Repositories!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
