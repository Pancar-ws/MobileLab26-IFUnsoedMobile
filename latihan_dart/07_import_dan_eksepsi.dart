import 'dart:math';

void main() {
  print("=== Import dart:math ===");
  int acak = Random().nextInt(10);
  print("Angka acak (0-9): $acak");

  print("\n=== Penanganan Eksepsi (Try-Catch) ===");
  // Contoh pembagian dengan nol menggunakan integer division operator ~/
  try {
    int a = 5 ~/ 0;
    print(a);
  } on UnsupportedError {
    print('Operasi tidak didukung (UnsupportedError ditangkap)');
  }

  try {
    int a = 5 ~/ 0;
    print(a);
  } catch (e) {
    print('Error umum ditangkap: $e');
  }
}
