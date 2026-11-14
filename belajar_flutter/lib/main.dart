import 'package:flutter/material.dart';
import 'package:belajar_flutter/hello_world.dart';
import 'package:belajar_flutter/column_widget.dart';
import 'package:belajar_flutter/row_widget.dart';
import 'package:belajar_flutter/ui/produk_form.dart';
import 'package:belajar_flutter/ui/produk_page.dart';
import 'package:belajar_flutter/login_page.dart';
import 'package:belajar_flutter/home_page.dart';
import 'package:belajar_flutter/about_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
      ),
      home: const MainMenuPage(),
    );
  }
}

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum Mobile IF Unsoed'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'MODUL 3: Routes, Side Menu & Local Storage',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          _menuItem(
            context,
            icon: Icons.login,
            title: 'Halaman Login & Local Storage',
            subtitle: 'Login admin/admin, simpan session via SharedPreferences',
            destination: const LoginPage(),
          ),
          _menuItem(
            context,
            icon: Icons.home,
            title: 'Halaman Home (dengan Side Menu)',
            subtitle: 'Menampilkan nama user yang tersimpan & Drawer Menu',
            destination: const HomePage(),
          ),
          _menuItem(
            context,
            icon: Icons.info,
            title: 'Halaman About',
            subtitle: 'Halaman kedua dengan integrasi Drawer Sidemenu',
            destination: const AboutPage(),
          ),
          const Divider(height: 32, thickness: 1.5),
          const Text(
            'MODUL 2: Pengenalan & Desain Widget',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
          ),
          const SizedBox(height: 8),
          _menuItem(
            context,
            icon: Icons.text_snippet,
            title: '1. Hello World',
            subtitle: 'StatelessWidget, Scaffold & Center Text',
            destination: const HelloWorld(),
          ),
          _menuItem(
            context,
            icon: Icons.view_column,
            title: '2. Column Widget',
            subtitle: 'Menyusun komponen vertikal (Kolom 1 - 4)',
            destination: const ColumnWidget(),
          ),
          _menuItem(
            context,
            icon: Icons.table_rows,
            title: '3. Row Widget',
            subtitle: 'Menyusun komponen horizontal (Row 1 - 4)',
            destination: const RowWidget(),
          ),
          _menuItem(
            context,
            icon: Icons.edit_note,
            title: '4. Form Produk & Detail',
            subtitle: 'StatefulWidget, TextField, dan kirim data',
            destination: const ProdukForm(),
          ),
          _menuItem(
            context,
            icon: Icons.list_alt,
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
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget destination,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(icon, color: Colors.blue.shade800),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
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
