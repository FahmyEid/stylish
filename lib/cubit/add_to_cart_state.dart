import 'package:equatable/equatable.dart';

class AddToCardState extends Equatable {
  const AddToCardState();
  @override
  List<Object?> get props => [];
}

class EmptyState extends AddToCardState {
}


class AddItemState extends AddToCardState {
  final List products;

  const AddItemState({required this.products});
  @override
  List<Object?> get props => [products];
}
