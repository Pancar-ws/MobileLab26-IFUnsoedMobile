void main() {
  int angka = 4;

  // 1. Percabangan (If - Else)
  print("=== Percabangan If-Else ===");
  if (angka > 5) {
    print("Angka lebih besar dari 5");
  } else {
    print("Angka tidak lebih besar dari 5");
  }

  // 2. Perulangan For Loop
  print("\n=== Perulangan For ===");
  for (int i = 0; i < 5; i++) {
    print("Iterasi ke-$i");
  }

  // 3. Perulangan While Loop
  print("\n=== Perulangan While ===");
  while (angka > 0) {
    print("Nilai angka: $angka");
    angka--;
  }
}
