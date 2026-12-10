import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../../data/date_source/product_service.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService service;

  ProductCubit(this.service) : super(ProductInitial());

  Future<void> loadProducts() async {
    emit(ProductLoading());
    try {
      final products = await service.getProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError("Failed to load products"));
    }
  }

  Future<void> addProduct(ProductModel product) async {
    try {
      await service.addProduct(product);
      await loadProducts();
    } catch (e) {
      emit(ProductError("Failed to add product"));
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await service.deleteProduct(id);
      await loadProducts();
    } catch (e) {
      emit(ProductError("Failed to delete product"));
    }
  }

  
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