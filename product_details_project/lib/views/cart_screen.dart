import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/components/empty_card_box.dart';
import 'package:product_details_project/components/mini_card.dart';
import 'package:product_details_project/models/vehicle_model.dart';

class CartScreen extends StatefulWidget {
  final List<Data> allVehicles;
  final Set<int> cartIds;

  const new({super.key, required this.allVehicles, required this.cartIds});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {


  @override
  Widget build(BuildContext context) {

    final cartVehicles = widget.allVehicles.where((element) => widget.cartIds.contains(element.id)).toList();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Cart"),
        backgroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [



              Expanded(
                child: cartVehicles.isEmpty ? 

                EmptyCardBox()

                : ListView.builder(
                  itemCount: cartVehicles.length,
                  itemBuilder: (context, index) {
                   final item = cartVehicles[index];
                
                    return MiniCard(
                      make: item.make!, 
                      imageURL: item.image!, 
                      year: item.year!,
                      price: item.price!, 
                      model: item.model!,
                      onRemove: () {
                        setState(() {
                          widget.cartIds.remove(item.id);
                        });
                      },);
                },)
                
              ),
              
              ElevatedButton.icon(
                onPressed: () {},
                
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 22, 3, 133),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  )
                ),
                label: Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 16, ),), icon: Icon(Icons.money_off, color: Colors.white,), 
              ),
            ],
          ),
        ),
      ),
    );
  }
}