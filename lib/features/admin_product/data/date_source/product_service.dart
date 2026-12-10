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
      return [];
    }
  }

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
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    try {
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