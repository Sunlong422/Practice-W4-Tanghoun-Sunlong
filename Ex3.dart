import 'package:flutter/material.dart';

enum Product {
  dart(
    title: 'Dart',
    description: 'the best object language',
    imagePath: 'assets/ex3/dart.png',
  ),
  flutter(
    title: "Flutter",
    description: 'the best mobile widet library',
    imagePath: 'assets/ex3/flutter.png',
  ),
  firebase(
    title: 'Firebase',
    description: 'the best cloud database',
    imagePath: 'assets/ex3/firebase.png',
  );

  const Product({
    required this.imagePath,
    required this.title,
    required this.description,
  });
  final String title;
  final String description;
  final String imagePath;
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(25),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(children: [SizedBox(width: 20), Image.asset(product.imagePath)]),
          Text(
            product.title,
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          Text(product.description, style: TextStyle(fontSize: 24)),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Product",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
              Expanded(
                child: Container(
                  color: const Color.fromARGB(255, 24, 120, 255),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ProductCard(product: Product.dart),
                        ProductCard(product: Product.flutter),
                        ProductCard(product: Product.firebase)
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
