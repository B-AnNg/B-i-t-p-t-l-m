import 'package:dart_application_b1/dart_application_b1.dart' as dart_application_b1;
import 'dart:io';
void main(List<String> arguments) {
 stdout.write('Nhap so luong kem: ');
 int sL=int.parse(stdin.readLineSync()!); 
 if(sL<=0){
  print('So luong kem phai >0');
  return;
 }
 stdout.write('Nhap gia tien kem: ');
 double gia=double.parse(stdin.readLineSync()!);  
 double sum=sL*gia;
 double giam=0;
if (sL>10){
  giam=sum*0.1;
}else if(sL>=5&&sL<=10){
  giam=sum*0.05;
}else{
  giam=0;}

double thanhTien=sum*(1-giam);
print('Tong tien phai tra la: $thanhTien');
}