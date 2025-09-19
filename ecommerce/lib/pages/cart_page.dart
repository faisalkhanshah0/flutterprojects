import 'package:ecommerce/components/cart_item.dart';
import 'package:ecommerce/model/cart.dart';
import 'package:ecommerce/model/shoe.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text("My Cart",style: TextStyle(color: Colors.grey.shade900, fontSize: 24, fontWeight: FontWeight.bold),),
          SizedBox(height: 10,),
          Expanded(child: ListView.builder(
            itemCount: value.getUserCart().length,
            itemBuilder: (context, index) {
            Shoe individualshoe = value.getUserCart()[index];
            return CartItem(shoe: individualshoe,);
          } ))
        ],),
      ));
  }
}