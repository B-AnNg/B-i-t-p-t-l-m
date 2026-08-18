import 'dart:io';

void main(List<String> arguments) {
  int n = 0;

  
  while (true) {
    stdout.write('Nhap so nguyen duong > 10: ');
    String? input = stdin.readLineSync();
    if (input != null && int.tryParse(input) != null) {
      n = int.parse(input);
      if (n > 10) {
        break; 
      }
    }
  
    print('Loi: Ban phai nhap mot so nguyen LON HON 10! Vui long nhap lai.\n');
  }

  String m = n.toString();


  int chuSo = m.length;
  print('\na. So chu so cua $n la: $chuSo');

  
  int sum = 0;
  for (int i = 0; i < m.length; i++) {
    sum += int.parse(m[i]);
  }
  print('b. Tong cac chu so: $sum');

 
  bool kt = false;
  for (int i = 0; i < m.length; i++) {
    int chuso = int.parse(m[i]);
    if (chuso % 2 != 0) { 
      kt = true;
      break;
    }
  }

  if (kt) {
    print('c. So $n CO chu so le');
  } else {
    print('c. So $n toan chan');
  }
}