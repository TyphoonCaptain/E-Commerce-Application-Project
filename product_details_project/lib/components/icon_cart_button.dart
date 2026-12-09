import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/models/vehicle_model.dart';
import 'package:product_details_project/views/cart_screen.dart';

class IconCartButton extends StatelessWidget {

  final List<Data> modelList;
  final Set<int> cartIds;
  const new({super.key, required this.modelList, required this.cartIds});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {

        List<Data> cartVehicles = modelList
            .where((product) => cartIds.contains(product.id))
            .toList();

        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => CartScreen(
              allVehicles: cartVehicles, 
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