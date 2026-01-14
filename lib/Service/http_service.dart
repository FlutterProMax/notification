import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:notification/Class/product.dart';

class HttpService{

  Future<List<Product>> getProducts() async {
    final link = Uri.parse("https://dummyjson.com/products");
    final response = await http.get(link);
    
    final data = json.decode(response.body);
    final List productsJson = data["products"];

    return productsJson.map((e) => Product.fromJson(e)).toList();
  }

}