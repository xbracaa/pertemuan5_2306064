import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget{
  //inisialisasi data variable
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  //constructor
  SecondPage({
    required this.name, 
    required this.price, 
    required this.imageUrl,
    required this.description
  });

  //widget builder
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Halaman Kedua", style: 
          TextStyle(color: Colors.white)
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Image.network(
            imageUrl,
            width: double.infinity, 
            height: 300,
            fit: BoxFit.cover
          ),
          Text(name,
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 16
            )),
          Text("Rp. $price", 
            style: TextStyle(
              color: Colors.green,
              fontSize: 14
            )),
          Text(description),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            }, 
            child: Text("Kembali")
          )
        ]
      ),
    );
  }
}