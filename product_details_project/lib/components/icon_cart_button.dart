import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/models/product_model.dart';
import 'package:product_details_project/views/cart_screen.dart';

class IconCartButton extends StatelessWidget {

  final List<Data> productList;
  final Set<int> cartIds;
  const new({super.key, required this.productList, required this.cartIds});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {

        List<Data> cartProducts = productList
            .where((product) => cartIds.contains(product.id))
            .toList();

        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => CartScreen(
              allProduct: cartProducts, 
              cartIds: cartIds
            ),
          )
        );
      }, 
      iconSize: 32,
      icon: Icon(Icons.shopping_cart),
    );
  }
}