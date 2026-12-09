import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/components/icon_cart_button.dart';
import 'package:product_details_project/models/vehicle_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final Data findVehicle;
  final List<Data> vehicleList;
  final Set<int> cartIds;
  const new({super.key, required this.cartIds, required this.vehicleList, required this.findVehicle});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Back"), 
        backgroundColor: Colors.white, 
        actions: [IconCartButton(modelList: widget.vehicleList, cartIds: widget.cartIds),],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                widget.findVehicle.image.toString(),
                width: double.infinity,
                height: 350,
                fit: BoxFit.cover,
                ),
          
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.findVehicle.make!, 
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold,)
                    ),
                    
                    SizedBox(height: 4,),
                    
                    Row(
                      children: [
                        Text(widget.findVehicle.model!,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, fontStyle: FontStyle.italic,color: Colors.grey.shade700),
                        ),

                        SizedBox(width: 8,),

                        Text(widget.findVehicle.year.toString(),
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, fontStyle: FontStyle.italic,color: Colors.grey.shade700),
                        ),
                      ],
                    ),
          
                    SizedBox(height: 8,),
        
                    Text("--------------------------", 
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 5.0,),
                    textAlign: TextAlign.center,
                    ),
                    Text("Description", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        
                    SizedBox(height: 4,),
        
                    Text(widget.findVehicle.description!,
                    style: TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.normal,
                      ),
                    textAlign: TextAlign.justify,),
        
        
                    SizedBox(height: 12,),
        
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(widget.findVehicle.price.toString(), style: TextStyle( color: Colors.green.shade700, fontSize: 18, fontWeight: FontWeight.w600)),
                            
                            SizedBox(width: 6,),
        
                            Text(widget.findVehicle.currency!, style: TextStyle( color: Colors.green.shade700, fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),

                        SizedBox(width: 20,),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {

                              setState(() {
                                widget.cartIds.add(widget.findVehicle.id!);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Added to Cart"),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.green,
                                margin: EdgeInsets.only(bottom: 80.0, left: 20.0, right: 20.0),)
                              );

                            },
                            
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 22, 3, 133),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(12),
                              )
                            ),
                            label: Text("Buy Now", style: TextStyle(color: Colors.white, fontSize: 16, ),), icon: Icon(Icons.add_to_home_screen_sharp, color: Colors.white,), 
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}