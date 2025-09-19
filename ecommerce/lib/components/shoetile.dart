import 'package:ecommerce/model/shoe.dart';
import 'package:flutter/material.dart';

class Shoetile extends StatelessWidget {
  Shoetile({super.key, required this.shoe, required this.onTap});

  Function() onTap;
  Shoe shoe;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(left: 25),
        width: 300,
        decoration: BoxDecoration(
          color: Color(0xFFC7C7C7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.asset(shoe.imagepath,)
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text(shoe.description,style: TextStyle(color: Colors.grey.shade900),),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [ 
                      Text(shoe.name,style: TextStyle(color: Colors.grey.shade900,fontWeight: FontWeight.bold, fontSize: 25),),
                      
                      Text('\$'+shoe.price,style: TextStyle(color: Colors.grey.shade900),),
                    ],
                  ),
                  GestureDetector(
                    onTap: onTap,
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                      ),
                      child: Icon(Icons.add,color: Colors.white,)
                    ),
                  ),
                ],
              ),
            )

          ],
        )
      );
  }
}