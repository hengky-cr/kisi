import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main(){
  List<Produk> katalog=[];
  dynamic nomor=1;
  bool jalan = true;
  void menu(){
    print('===============================');
    print('--Supermarket Apa Adanya--');
    print('===============================');
    print('1. Tambah produk\n2. Lihat produk\n3. Hapus produk\n4. keluar');
    print('===============================');
  }
  void tambahproduk(){
    print('--Tambah produk--');
    print('===============================');
    print('1. Produk susu steril\n2. Produk susu UHT');
    print('===============================');
    stdout.write('Pilih produk(1/2): ');
    var input1 = int.parse(stdin.readLineSync()!);
    switch (input1) {
      case 1:
        stdout.write('Nama Produk Susu Steril : ');
        var x = stdin.readLineSync()!;
        stdout.write('Harga produk susu steril : ');
        var y = double.parse(stdin.readLineSync()!);
        stdout.write('Kemasan produk susu steril (1. Kaca / 2. Kaleng): ');
        var z = int.parse(stdin.readLineSync()!);
        stdout.write('Apakah ada diskon (ya/tidak) : ');
        var a = stdin.readLineSync()!;
        var inputdiskon = 0;
        var kemasan;
        
        if(a == 'ya'){
          stdout.write('berapa persen diskon? (tanpa %): ');
          inputdiskon = int.parse(stdin.readLineSync()!);
          
        }

        if(z == 1){
          kemasan = 'Kaca';
        }else if(z == 2){
           kemasan = 'Kaleng';
        }else{
           kemasan = '';
        }
        var produkbaru = Produksususteril(id: nomor, harga: y, kemasan: kemasan, nama: x);
        if(inputdiskon>0){
          produkbaru.sethargadiskon = produkbaru.hargaDiskon(inputdiskon, produkbaru.getharga,);
        }
        
       
        katalog.add(produkbaru);
        
        break;
      case 2:
        stdout.write('Nama produk susu UHT : ');
        var inputx= stdin.readLineSync()!;
        stdout.write('Harga produk susu UHT : ');
        var inputy= double.parse(stdin.readLineSync()!);
        stdout.write('Rasa produk susu UHT : ');
        var inputz = stdin.readLineSync()!;
        
        var produkbaru = Produksusuuht(id: nomor, nama: inputx, harga: inputy, rasa: inputz );
        katalog.add(produkbaru);
        break;
      default:
    }
    nomor++;
    print('produk berhasil ditambahkan');
  }
  void lihatproduk(){
    print('--Lihat produk--');
    print('===============================');
    var nomor=1;
    if(katalog.length==0){
      print('katalog kosong!');
    }else{
      for (var element in katalog) {
        if(element is Produksususteril){
          print('${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'tidak ada diskon'}');
          
        }else if(element is Produksusuuht){
          print('${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}');
        }
      nomor++;
    }
    }
    
  }
  void hapusproduk(){
    lihatproduk();
    stdout.write('Pilih id produk yang mau dihapus (1/2/3...): ');
    var input2 = int.parse(stdin.readLineSync()!);
    var posisi = -1;
    var produkterpilih;
    for (var i = 0; i < katalog.length; i++) {
      if(katalog[i].getid == input2){
        produkterpilih = katalog[i];
        posisi = i;
        break;
      }
    }
    if(posisi == -1){
      print('produk tidak ada dalam list');
    }else{
      stdout.write('Apakah anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ');
    
    var verifinput = stdin.readLineSync()!;
    if(verifinput == 'ya'){
      katalog.removeAt(posisi);
      print('Produk berhasil dihapus');
    }else{
      print('produk tidak jadi dihapus');
    }
    }
  }

 
while (jalan == true) {
  menu();
  stdout.write('Pilih menu (1/2/3/4): ');
  var input = int.parse(stdin.readLineSync()!);
  switch (input) {
    case 1:
      tambahproduk();
      break;
    case 2:
      lihatproduk();
      break;
    case 3:
      hapusproduk();
      break;
    case 4:
      exit(0);
    default:
  }
}
 
}