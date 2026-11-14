class Mahasiswa {
  String nama;
  int usia;

  // Constructor
  Mahasiswa(this.nama, this.usia);

  // Method
  void perkenalan() {
    print("Halo, saya $nama dan saya berusia $usia tahun.");
  }
}

void main() {
  Mahasiswa mhs = Mahasiswa("Alice", 22);
  mhs.perkenalan();
}
