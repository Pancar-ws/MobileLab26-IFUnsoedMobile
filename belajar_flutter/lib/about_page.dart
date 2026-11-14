import 'package:flutter/material.dart';
import 'package:belajar_flutter/sidemenu.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Page'),
      ),
      body: const Center(
        child: Text(
          'Ini adalah halaman About',
          style: TextStyle(fontSize: 18),
        ),
      ),
      drawer: const Sidemenu(),
    );
  }
}
