import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  //inisialisasi data variable
  final String name;
  final int price;
  final String imageUrl;

  //constructor
  HomePage({
    required this.name, 
    required this.price, 
    required this.imageUrl
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Image.network(
            imageUrl
          ),
          Text(name, 
          style: TextStyle(
            fontWeight: .bold, 
            fontSize: 16
            )
          ),
          Text(
            price.toString(), 
            style: TextStyle(
              color: Colors.green, 
              fontSize: 14)
          ),
          ElevatedButton(
            child: Text('Detail'),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          )
        ],

        
      )
    );
  }
}