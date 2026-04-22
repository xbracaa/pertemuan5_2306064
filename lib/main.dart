import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  //membuat data produk
  final String name = "Produk Pertama";
  final int price = 200000;
  final String imageUrl = "https://picsum.photos/id/0/300/200";
  final String description = "Deskripsi Produk Pertama, ini adalah deskripsi produk pertama. Laptop Gacor";
  //widget builder
  @override
  Widget build(BuildContext context) {
    return (
      MaterialApp(
        //inisialisasi route
        initialRoute: '/',
        //memasukan nama routing lainnya
        routes: {
          '/': (context) => HomePage(
            //parameter yang dikirim
            name:name, price:price, imageUrl:imageUrl
          ),
          '/second': (context) => SecondPage(
            //parameter yang dikirim
            name:name, price:price, imageUrl:imageUrl, description:description
          ),
        },
      )
    );
  }
}