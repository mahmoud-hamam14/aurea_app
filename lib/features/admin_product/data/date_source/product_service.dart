<<<<<<< HEAD
import 'dart:developer';
import 'package:nti_ecommerce_team4/core/network/dio_helper.dart';
import 'package:nti_ecommerce_team4/features/admin_product/data/models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> getProducts() async {
    try {

      final response = await DioHelper.get(url: "products");
      
      if (response.data != null && response.data['items'] != null) {
        final data = response.data['items'] as List;
        return data.map((json) => ProductModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
     // log("Error fetching products in Admin: $e");
=======
import 'package:dio/dio.dart';
import 'package:nti_ecommerce_team4/features/admin_product/data/models/product_model.dart';

class ProductService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://accessories-eshop.runasp.net/api/"));

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dio.get("/products");

  
      final data = response.data['data'] as List;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      print("Error fetching products: $e");
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
      return [];
    }
  }

<<<<<<< HEAD
  Future<bool> addProduct(ProductModel product) async {
    try {
      final data = product.toJson();
      final response = await DioHelper.post(url: "products", data: data);
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
     // log("Error adding product: $e");
      return false;
    }
  }

  Future<bool> deleteProduct(String id) async {
    try {
      final response = await DioHelper.delete(url: "products/$id");
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      return false;
=======
  Future<String> addProduct(ProductModel product) async {
    try {
      final response = await dio.post("/products", data: product.toJson());

      final message = response.data['message'] ?? "Product saved successfully ";
      print("Product added: $message");
      return message;
    } catch (e) {
      print("Error adding product: $e");
      return "Failed to save product ";
    }
  }

  Future<String> deleteProduct(String id) async {
    try {
      final response = await dio.delete("/products/$id");

      final message = response.data['message'] ?? "Product deleted successfully ";
      print("Product deleted: $message");
      return message;
    } catch (e) {
      print("Error deleting product: $e");
      return "Failed to delete product ";
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
<<<<<<< HEAD
      final response = await DioHelper.get(url: "products", queryParameters: {"name": query});
      if (response.data != null && response.data['items'] != null) {
        final data = response.data['items'] as List;
        return data.map((json) => ProductModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
=======
      final response = await dio.get("/products/search", queryParameters: {
        "q": query,
      });

      
      final data = response.data['data'] as List;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      print("Error searching products: $e");
      return [];
    }
  }
}
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
