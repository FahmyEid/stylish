import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish/cubit/add_to_cart_cubit.dart';
import 'package:stylish/cubit/add_to_cart_state.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart"), centerTitle: true),
      body: BlocBuilder<AddToCartCubit, AddToCardState>(
        builder: (context, state) {
          if(state is EmptyState){
            return Center(child: Text("no Item"),);
          }
          if(state is AddToCardState){
            return ListView.builder(itemBuilder: (context,index){
              return Card(
                
              );
            });
          }

        },
      ),
    );
  }
}
