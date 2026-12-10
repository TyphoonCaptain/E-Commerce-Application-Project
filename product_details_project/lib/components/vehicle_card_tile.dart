import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/models/vehicle_model.dart';

class VehicleCardTile extends StatelessWidget {
  final Data findVehicle;
  const new({super.key, required this.findVehicle});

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
                findVehicle.image.toString(),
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
                Text(findVehicle.make!, style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                  )
                ),
                
                Text(findVehicle.model!, style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  overflow: TextOverflow.ellipsis
                  ),
                ),
                
                SizedBox(width: 8,),
                
                

                Row(
                  children: [
                    Expanded(
                      child: Text("${findVehicle.year} Model", style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        fontStyle: FontStyle.italic
                        ),
                      ),
                    ),

                    Text(findVehicle.price.toString(), style: TextStyle(
                      color:const Color.fromARGB(255, 9, 133, 190),
                      fontSize: 14, 
                      fontWeight: FontWeight.w700
                      ),
                    ),

                    SizedBox(width: 8,),
                    
                    Text(findVehicle.currency!, style: TextStyle(
                      color: const Color.fromARGB(255, 9, 133, 190),
                      fontSize: 14, 
                      fontWeight: FontWeight.w700
                    ),
                ),
                  ],
                ),

                

              ],
            ),
          ),
        ],
      ),
    );
                  
  }
}