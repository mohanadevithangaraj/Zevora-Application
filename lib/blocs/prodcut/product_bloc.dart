
import 'package:bloc/bloc.dart';
import 'package:fresh_track/models/product_models.dart';
import 'package:fresh_track/services/product_services.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductDataBase productDataBase = ProductDataBase();

  ProductBloc() : super(ProductInitial()) {
    on<GetProductEvent>(_getProductBloc);
    on<AddProductEvent>(_addProductBloc);
    on<UpdateProductEvent>(_updateProductBloc);
    on<DeleteProductEvent>(_deleteProductBloc);
  }

  // GET PRODUCT
  Future<void> _getProductBloc(
      GetProductEvent event,
      Emitter<ProductState> emit) async {
    emit(ProductLoading());

    try {
      final products = await productDataBase.ProductGetdata();
      emit(ProductLoaded(products: products));
    } catch (error) {
      emit(ProductError(error: error.toString()));
    }
  }

  // ADD PRODUCT
  Future<void> _addProductBloc(
      AddProductEvent event,
      Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final isAdded =
    await productDataBase.ProductInsertData(event.productss);

    if (isAdded) {
      add(GetProductEvent());
    } else {
      emit(ProductError(error: 'Failed to add product'));
    }
  }

  // UPDATE PRODUCT
  Future<void> _updateProductBloc(
      UpdateProductEvent event,
      Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final isUpdated =
    await productDataBase.ProductUpdateData(event.productss);

    if (isUpdated) {
      add(GetProductEvent());
    } else {
      emit(ProductError(error: 'Failed to update product'));
    }
  }

  // DELETE PRODUCT
  Future<void> _deleteProductBloc(
      DeleteProductEvent event,
      Emitter<ProductState> emit) async {
    emit(ProductLoading());

    final isDeleted =
    await productDataBase.ProductDeleteData(event.productss);

    if (isDeleted) {
      add(GetProductEvent());
    } else {
      emit(ProductError(error: 'Failed to delete product'));
    }
  }
}
