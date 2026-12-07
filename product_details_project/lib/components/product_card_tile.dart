import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/models/product_model.dart';

class ProductCardTile extends StatelessWidget {
  final Data findProduct;
  const new({super.key, required this.findProduct});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color:Colors.black26,
            offset: Offset(0, 8)
          )
        ]
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.vertical(top:Radius.circular(12)),
              child: Image.network(
                findProduct.image.toString(),
                width: double.infinity,
                fit: BoxFit.cover,
                ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(findProduct.name!, style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                  )
                ),
                
                Text(findProduct.tagline!, style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  overflow: TextOverflow.ellipsis
                  ),
                ),

                Text(findProduct.price!, style: TextStyle(
                  color:const Color.fromARGB(255, 9, 133, 190),
                  fontWeight: FontWeight.w700
                ),)

              ],
            ),
          ),
        ],
      ),
    );
                  
  }
}