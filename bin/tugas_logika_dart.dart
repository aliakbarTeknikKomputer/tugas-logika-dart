void main() {
  print('1. Bilangan Prima (17): ${cekPrima(17)}');
  print('2. Faktorial (5): ${faktorial(5)}');
  print('3. Palindrom ("katak"): ${cekPalindrom("katak")}');
  print('4. FizzBuzz (1-15):');
  fizzBuzz(15);
  print('5. Deret Fibonacci (7 suku): ${fibonacci(7)}');
  print('6. Cek Ganjil/Genap (10): ${ganjilGenap(10)}');
  print('7. Tahun Kabisat (2024): ${tahunKabisat(2024)}');
  print('8. Nilai Terbesar [4, 19, 2, 88, 12]: ${cariMaksimum([4, 19, 2, 88, 12])}');
  print('9. Balik Kata ("dart"): ${balikKata("dart")}');
  print('10. Jumlah Digit (12345): ${jumlahDigit(12345)}');
}

// 1. Bilangan Prima
bool cekPrima(int n) {
  if (n < 2) return false;
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

// 2. Faktorial
int faktorial(int n) {
  int hasil = 1;
  for (int i = 2; i <= n; i++) {
    hasil *= i;
  }
  return hasil;
}

// 3. Palindrom
bool cekPalindrom(String teks) {
  String bersih = teks.toLowerCase().replaceAll(' ', '');
  String terbalik = bersih.split('').reversed.join('');
  return bersih == terbalik;
}

// 4. FizzBuzz
void fizzBuzz(int batas) {
  for (int i = 1; i <= batas; i++) {
    if (i % 15 == 0) {
      print('FizzBuzz');
    } else if (i % 3 == 0) {
      print('Fizz');
    } else if (i % 5 == 0) {
      print('Buzz');
    } else {
      print(i);
    }
  }
}

// 5. Fibonacci
List<int> fibonacci(int jumlah) {
  List<int> deret = [0, 1];
  for (int i = 2; i < jumlah; i++) {
    deret.add(deret[i - 1] + deret[i - 2]);
  }
  return deret.take(jumlah).toList();
}

// 6. Ganjil atau Genap
String ganjilGenap(int angka) => (angka % 2 == 0) ? 'Genap' : 'Ganjil';

// 7. Tahun Kabisat
bool tahunKabisat(int tahun) => (tahun % 4 == 0 && tahun % 100 != 0) || (tahun % 400 == 0);

// 8. Cari Nilai Maksimum
int cariMaksimum(List<int> angka) {
  int maks = angka[0];
  for (var n in angka) {
    if (n > maks) maks = n;
  }
  return maks;
}

// 9. Balik String
String balikKata(String kata) => kata.split('').reversed.join('');

// 10. Jumlah Semua Digit Angka
int jumlahDigit(int angka) {
  int total = 0;
  int temp = angka.abs();
  while (temp > 0) {
    total += temp % 10;
    temp ~/= 10;
  }
  return total;
}