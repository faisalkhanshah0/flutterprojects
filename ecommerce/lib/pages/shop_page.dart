import 'package:ecommerce/components/shoetile.dart';
import 'package:ecommerce/model/cart.dart';
import 'package:ecommerce/model/shoe.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {

  addShoetoCart(Shoe shoe) {
    Provider.of<Cart>(context, listen: false).addUserCart(shoe);

    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text("Successfully added"),
        content: Text("Check your cart"),
      ),
    );

  }


  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, value, child) => Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          margin: EdgeInsets.symmetric(horizontal: 25),
          decoration: BoxDecoration(color: Colors.grey.shade100,borderRadius: BorderRadius.circular(8)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Search", style: TextStyle(color: Colors.grey),),
              Icon(Icons.search, color: Colors.grey,),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 25),
          child: Text("everyone flies.. some fly longer than others", style: TextStyle(color: Colors.grey.shade600),),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("Hot Picks 🔥",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
              Text("See all",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),),
            ],
          ),
        ),

        SizedBox(height: 10,),

        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context,index) {
              Shoe shoe = value.getShop()[index];
              return Shoetile(shoe: shoe,onTap: () => addShoetoCart(shoe),);
            },
            itemCount: 4,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 25, left: 25, right: 25),
          child: Divider(
            color: Colors.grey.shade300,
          ),
        )
      ],
    ), 
    );
  }
}

