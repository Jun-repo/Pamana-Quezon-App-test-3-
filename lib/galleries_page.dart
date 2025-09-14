import 'package:flutter/material.dart';

class GalleriesPage extends StatelessWidget {
  const GalleriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Galleries")),
      body: const Center(
        child: Text("Welcome to Galleries!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
