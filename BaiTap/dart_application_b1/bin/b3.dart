import 'dart:io';
import 'package:dart_application_b1/dart_application_b1.dart';

void main() {
  List<int> danhSach = [];

  int n = 0;
  while (true) {
    stdout.write('Nhap so luong phan tu cua danh sach (n > 0): ');
    String? input = stdin.readLineSync();
    if (input != null && int.tryParse(input) != null && int.parse(input) > 0) {
      n = int.parse(input);
      break;
    }
    print('So luong khong hop le! Vui long nhap so nguyen lon hon 0.\n');
  }

  print('\n Nhap danh sach cac so nguyen ');
  for (int i = 0; i < n; i++) {
    while (true) {
      stdout.write('Nhap phan tu thu ${i + 1}: ');
      String? input = stdin.readLineSync();
      if (input != null && int.tryParse(input) != null) {
        danhSach.add(int.parse(input));
        break;
      }
      print('Vui long nhap mot so nguyen hop le!');
    }
  }

  print(' Danh sach vua nhap: $danhSach');

  
  int tong = 0;
  for (int x in danhSach) {
    tong += x;
  }
  print(' Tong cac phan tu trong danh sach: $tong');

  List<int> soNguyenTo = [];
  for (int x in danhSach) {
    if (laSoNguyenTo(x)) {
      soNguyenTo.add(x);
    }
  }
  if (soNguyenTo.isNotEmpty) {
    print('Cac so nguyen to trong danh sach: $soNguyenTo');
  } else {
    print('Khong co so nguyen to nao trong danh sach.');
  }

  int giaTri = 0;
  while (true) {
    stdout.write('Nhap vao mot gia tri can kiem tra: ');
    String? input = stdin.readLineSync();
    if (input != null && int.tryParse(input) != null) {
      giaTri = int.parse(input);
      break;
    }
    print('Vui long nhap mot so nguyen hop le!');
  }

  List<int> viTri = [];
  for (int i = 0; i < danhSach.length; i++) {
    if (danhSach[i] == giaTri) {
      viTri.add(i);
    }
  }

  if (viTri.isNotEmpty) {
    print('-> Gia tri $giaTri CO trong danh sach.');
    print('   Vi tri (chi so index tu 0): ${viTri.join(", ")}');
    print('   Thu tu trong danh sach (tu 1): ${viTri.map((e) => e + 1).join(", ")}');
  } else {
    danhSach.insert(0, giaTri);
    print('-> Gia tri $giaTri KHONG CO trong danh sach.');
    print('   Da them $giaTri vao dau danh sach!');
    print('   Danh sach moi sau khi them: $danhSach');
  }
}