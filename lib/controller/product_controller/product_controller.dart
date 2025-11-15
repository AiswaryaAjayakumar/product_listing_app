
import 'package:http/http.dart' as http;
import 'package:product_listing_app/model/product_model/product_model.dart';


class ProductController {
  List<ApiGetProducts> products = [];
  bool isLoading = false;


  Future<void> loadProducts() async {
    isLoading = true;

    final response =
        await http.get(Uri.parse("https://fakestoreapi.com/products"));

    if (response.statusCode == 200) {
      products = apiGetProductsFromJson(response.body);
    } else {
      throw Exception("Failed to load products");
    }

    isLoading = false;
  }
}
