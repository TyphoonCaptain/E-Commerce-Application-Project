import "dart:convert";
import "package:http/http.dart" as http;
import "package:product_details_project/models/vehicle_model.dart";

class ApiService {

  Future<VehicleModel> fetchProducts() async{
    final response = await http.get(Uri.parse("https://wantapi.com/vehicles.php"));

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);

      return VehicleModel.fromJson(decodedData);
    }
    else
    {
      throw Exception("Failed to load vehicles");
    }

  }
}