import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/cubit/add_to_cart_state.dart';
import 'package:stylish/features/home/widgets/product_modell.dart';

class AddToCartCubit extends Cubit<AddToCardState> {
AddToCartCubit() : super(EmptyState());
  final List<ProductModel> products = [];

  void addItem(product) {
    final updatedProducts = products..add(product);
    emit(AddItemState(products: updatedProducts));
  }
}
