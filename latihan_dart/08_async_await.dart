Future<void> main() async {
  print("Memulai pemrosesan...");
  await prosesData();
  print("Pemrosesan selesai.");
}

Future<void> prosesData() async {
  // Simulasi proses asinkronus (menunggu 2 detik)
  await Future.delayed(Duration(seconds: 2));
  print("Data diproses.");
}
