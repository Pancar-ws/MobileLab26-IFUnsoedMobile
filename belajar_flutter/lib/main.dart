import 'package:flutter/material.dart';
import 'package:belajar_flutter/hello_world.dart';
import 'package:belajar_flutter/column_widget.dart';
import 'package:belajar_flutter/row_widget.dart';
import 'package:belajar_flutter/ui/produk_form.dart';
import 'package:belajar_flutter/ui/produk_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Flutter Pertama',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),
      home: const MenuModul2(),
    );
  }
}

class MenuModul2 extends StatelessWidget {
  const MenuModul2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modul 2 - Widget & Design'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _menuItem(
            context,
            title: '1. Hello World',
            subtitle: 'Contoh dasar StatelessWidget, Scaffold & AppBar',
            destination: const HelloWorld(),
          ),
          _menuItem(
            context,
            title: '2. Column Widget',
            subtitle: 'Menyusun widget secara vertikal',
            destination: const ColumnWidget(),
          ),
          _menuItem(
            context,
            title: '3. Row Widget',
            subtitle: 'Menyusun widget secara horizontal',
            destination: const RowWidget(),
          ),
          _menuItem(
            context,
            title: '4. Form Produk & Detail',
            subtitle: 'StatefulWidget, TextField, dan Navigasi kirim data',
            destination: const ProdukForm(),
          ),
          _menuItem(
            context,
            title: '5. List Data Produk (ListView)',
            subtitle: 'ListView dengan Card dan ListTile',
            destination: const ProdukPage(),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget destination,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
      ),
    );
  }
}
