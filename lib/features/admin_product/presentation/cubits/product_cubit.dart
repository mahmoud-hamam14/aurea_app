<<<<<<< HEAD
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce_team4/features/admin_product/presentation/cubits/product_state.dart';
import '../../data/date_source/product_service.dart';
import '../../data/models/product_model.dart';
=======
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../../data/date_source/product_service.dart';
import 'product_state.dart';
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0

class ProductCubit extends Cubit<ProductState> {
  final ProductService service;

  ProductCubit(this.service) : super(ProductInitial());

  Future<void> loadProducts() async {
    emit(ProductLoading());
<<<<<<< HEAD
    final products = await service.getProducts();
    emit(ProductLoaded(products));
=======
    try {
      final products = await service.getProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError("Failed to load products"));
    }
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
  }

  Future<void> addProduct(ProductModel product) async {
    try {
<<<<<<< HEAD
      final success = await service.addProduct(product);
      
      if (success) {
        log("Product added successfully, reloading list...");
        await loadProducts();
      } else {
        emit(ProductError("Server rejected the product. Check logs for details."));
      }
    } on DioException catch (e) {
      String errorMessage = "Failed to add product";
      if (e.response?.data != null) {
        errorMessage = "Server Error: ${e.response?.data}";
      }
      emit(ProductError(errorMessage));
    } catch (e) {
      emit(ProductError("An unexpected error occurred: $e"));
=======
      await service.addProduct(product);
      await loadProducts();
    } catch (e) {
      emit(ProductError("Failed to add product"));
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
    }
  }

  Future<void> deleteProduct(String id) async {
<<<<<<< HEAD
    final success = await service.deleteProduct(id);
    if (success) {
      await loadProducts();
    } else {
=======
    try {
      await service.deleteProduct(id);
      await loadProducts();
    } catch (e) {
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
      emit(ProductError("Failed to delete product"));
    }
  }

<<<<<<< HEAD
  Future<void> searchProducts(String query) async {
    emit(ProductLoading());
    final products = await service.searchProducts(query);
    emit(ProductLoaded(products));
  }
}
=======
  
  Future<void> searchProducts(String query) async {
    emit(ProductLoading());
    try {
      final products = await service.searchProducts(query);
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError("Failed to search products"));
    }
  }
}
>>>>>>> 7ee282b747e296b3e00e877993caedf1a4a9bde0
