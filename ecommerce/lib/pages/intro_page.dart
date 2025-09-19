import 'package:ecommerce/pages/home_page.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // appBar: AppBar(title: Center(child: Text("Demo App")),backgroundColor: Colors.amber,),
        backgroundColor: Colors.grey.shade300,
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(0),
                child: Image.asset('lib/images/nike.png',height: 240,width: 240,),
              ),
              SizedBox(height: 48,),
              Text("Just Do It",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              SizedBox(height: 24,),
              Text("Brand new sneakers and custom kicks made with premium quality",style: TextStyle(fontSize: 16,color: Colors.grey),textAlign: TextAlign.center,),
              SizedBox(height: 48,),
              GestureDetector(
                onTap: ()=>{
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()))
                },
                child: Container(
                  
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  height: 70,
                  margin: EdgeInsets.only(left: 10,right: 10),
                  child: Center(child: Text("Shop Now",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),)),
                ),
              ) 
            ],
          ),
        )
      );
  }
}