import 'dart:developer';
import 'package:material_ui/material_ui.dart';
import 'package:product_details_project/components/icon_cart_button.dart';
import 'package:product_details_project/components/product_card_tile.dart';
import 'package:product_details_project/models/vehicle_model.dart';
import 'package:product_details_project/services/api_service.dart';
import 'package:product_details_project/views/product_detail_screen.dart';

class ProductScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  ApiService apiService = ApiService();
  List<Data> allVehicle = [];
  bool isLoading = false;
  String errorMessage = "";

  Set<int> cartIds = {};


  Future<void> loadVehicles () async {
    try {
      setState(() {
        isLoading = true;
      });

      final allList = await apiService.fetchProducts();

      log("Ürünler başarılı bir şekilde getirildi");

      setState(() {
        allVehicle = allList.data ?? [];
      });
    } catch (e) {
      log("Verileri getirme işlemi sırasında hata meydana geldi");
      setState(() {
        errorMessage = "Failed to load vehicles";
      });
      
    }finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    loadVehicles();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Techno Store", 
                    style: TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold,
                      ),
                  ),


                  IconCartButton(modelList: allVehicle, cartIds: cartIds),


                ],
              ),

              SizedBox(height: 6,),

              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search Products",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 14
                    )
                  ),
                ),
              ),

              SizedBox(height: 16,),


              ClipRRect(

                borderRadius: BorderRadius.circular(12),

                child: Image.network(
                  "https://wantapi.com/assets/banner.png", 
                  width: double.infinity, 
                  height: 80,
                  fit: BoxFit.cover
                ),
              ),

              SizedBox(height: 16,),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async{
                    setState(() {
                      loadVehicles();
                    });
                  },
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, 
                      crossAxisSpacing: 10, 
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.66),
                    itemCount: allVehicle.length,
                    itemBuilder: (context, index) {
                      final findVehicle = allVehicle[index];
                  
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(cartIds: cartIds, vehicleList: allVehicle, findVehicle: findVehicle),
                            )
                          );
                        },
                        child: ProductCardTile(findVehicle: findVehicle)); // Ürünlerin tasarım yapısı
                    },
                  ),
                ),
              )
            ],
          ),
        )),
    );
  }
}