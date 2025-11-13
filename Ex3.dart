import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HomeApp()));
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Products',
        ),
      ),
      backgroundColor: Colors.blueAccent,
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            ProductCard(product: Product.dart),
            ProductCard(product: Product.flutter),
            ProductCard(product: Product.firebase),
          ],
        ),
      ), 
    );
  }
}

enum Product implements Comparable<Product>{
  
  dart(title:'Dart', description:'The best object language', image:'assets/ex3/dart.png'),
  flutter(title:'Flutter', description:'The best mobile widget library', image:'assets/ex3/flutter.png'),
  firebase(title:'Firebase', description:'The best cloud database', image:'assets/ex3/firebase.png');

  const Product({
    required this.title,
    required  this.description,
    required this.image
  });

  final String title;
  final String description;
  final String image;

  @override
  int compareTo(Product other) {
    return title.compareTo(other.title);
  }

}


class ProductCard extends StatelessWidget {
  final Product product;
  
  const ProductCard({
    super.key, 
    required this.product
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(10),
      child: SizedBox(
        width: 1000,
        child: Padding(
          padding: EdgeInsetsGeometry.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image(
                image: AssetImage(product.image),
                width: 50,
              ),
              Text(product.title, style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),//
              Text(product.description),
            ],
          ),
        ),
      ),
    );
  }
}
