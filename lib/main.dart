import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleEcommerceApp());
}

class SimpleEcommerceApp extends StatelessWidget {
  const SimpleEcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple E-Commerce',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // بيانات المنتجات ثابتة ومتكررة
  final List<Map<String, dynamic>> products = const [
    {
      "name": "Strawberry",
      "price": "50\$",
      "image": "assets/images/home1.png"
    },
    {
      "name": "Fruit Plate",
      "price": "30\$",
      "image": "assets/images/fruit basket-amico 1.png"
    },
    {
      "name": "Pineapple",
      "price": "20\$",
      "image": "assets/images/pineapple-cuate 1.png"
    },
    // التكرار
    {
      "name": "Strawberry",
      "price": "50\$",
      "image": "assets/images/home1.png"
    },
    {
      "name": "Fruit Plate",
      "price": "30\$",
      "image": "assets/images/fruit basket-amico 1.png"
    },
    {
      "name": "Pineapple",
      "price": "20\$",
      "image": "assets/images/pineapple-cuate 1.png"
    },
    {
      "name": "Strawberry",
      "price": "50\$",
      "image": "assets/images/home1.png"
    },
    {
      "name": "Fruit Plate",
      "price": "30\$",
      "image": "assets/images/fruit basket-amico 1.png"
    },
    {
      "name": "Pineapple",
      "price": "20\$",
      "image": "assets/images/pineapple-cuate 1.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple E-Commerce'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Banner
          Image.asset('assets/images/Offer_1.png'),

          const SizedBox(height: 16),

          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.asset(
                              product['image'],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['name'],
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product['price'],
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
