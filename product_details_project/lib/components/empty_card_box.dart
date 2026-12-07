import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class EmptyCardBox extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey.shade400,),

          SizedBox(height: 14,),

          Text("Your cart is empty!", style: TextStyle(fontSize: 16, color: Colors.grey.shade500),),

          SizedBox(height: 12,),

          Text("Add items to start shopping.", style: TextStyle( fontSize: 16, color: Colors.grey),)
        ],
      ),
    );
  }
}