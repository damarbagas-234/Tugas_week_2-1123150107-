import 'dart:io';

double _readNumber(String label) {
  while (true) {
    stdout.write('$label: ');
    final input = stdin.readLineSync();
    if (input == null) continue;
    final value = double.tryParse(input.trim());
    if (value != null) return value;
    print('Input tidak valid. Tolong masukan angka');
  }
}

void main() {
  while (true) {
    print('\n===== KALKULATOR SEDERHANA =====');
    print('\n1) TAMBAH');
    print('2) KURANG');
    print('3) KALI');
    print('4) BAGI');
    print('5) SISA BAGI/MODULUS (FITUR BARU)');
    print('6) KELUAR');
    stdout.write('\nPILIH 1-6: ');
    final pilih = stdin.readLineSync()?.trim();

    if (pilih == '6') {
      print('\nTERIMA KASIH. SELAMAT TINGGAL!!!!');
      return;
    }

    final a = _readNumber('\nMASUKKAN ANGKA PERTAMA');
    final b = _readNumber('MASUKKAN ANGKA KEDUA');

    switch (pilih) {
      case '1':
        print('\nHASILNYA : ${a + b}');

      case '2':
        print('\nHASILNYA : ${a - b}');

      case '3':
        print('\nHASILNYA : ${a * b}');

      case '4':
        print('\nHASILNYA : ${a / b}');

      case '5':
        print('\nHASILNYA : ${a % b}');

      default:
        print('');
    }
  }
}
