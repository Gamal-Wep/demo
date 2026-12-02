import 'package:demo/model/cart_model.dart';
import 'package:demo/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomList extends StatelessWidget {
  CartItem model;
  CustomList({required this.model, super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<CartProvider>();
    return Card(
      elevation: 5,
      child: ListTile(
        leading: Image.network(
          model.image,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.broken_image),
          width: 50,
          height: 50,
        ),
        title: Text(model.name),
        subtitle: Text(
          "${model.price}\$",
          style: TextStyle(color: Colors.blueAccent),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (model.quantity > 1) {
                        providerObject.updateCartProvider(
                          cartItemId: model.id,
                          quantity: model.quantity - 1,
                        );
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                  Text("${model.quantity}"),
                  IconButton(
                    onPressed: () {
                      providerObject.updateCartProvider(
                        cartItemId: model.id,
                        quantity: model.quantity + 1,
                      );
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                providerObject.deleteCartProvider(model.id);
              },
              icon: Icon(Icons.delete_outline, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
