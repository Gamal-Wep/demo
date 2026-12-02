import 'package:demo/model/prodects_model.dart';
import 'package:demo/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  final Product model;
  const new({required this.model, super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<CartProvider>();
    return Card(
      elevation: 5,
      child: Column(
        children: [
          Image.network(
            model.image,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image),
            height: 96,
            fit: BoxFit.cover,
          ),
          Text(
            model.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(model.description, maxLines: 2, style: TextStyle(fontSize: 14)),
          SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("${model.price}\$", style: TextStyle(color: Colors.green)),
              FilledButton.icon(
                onPressed: () {
                  providerObject.addToCartProvider(
                    productId: model.id,
                    quantity: 1,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Added Successfully"),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                icon: Icon(Icons.add_shopping_cart),
                label: Text("Add"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
