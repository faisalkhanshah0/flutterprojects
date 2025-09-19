import 'package:ecommerce/components/bottom_nav_bar.dart';
import 'package:ecommerce/pages/cart_page.dart';
import 'package:ecommerce/pages/shop_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int _selectedIndex = 0;

  void onTabChange(value){
    setState(() {
      _selectedIndex = value;
    });
  }

  final List _pages = [
    ShopPage(),
    CartPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(left: 12),
              child: IconButton(
                onPressed: (){
                  Scaffold.of(context).openDrawer();
                }, icon: Icon(Icons.menu),
                color: Colors.black,
                ),
            );
          }
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey.shade900,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                // DrawerHeader(
                //   child: Image.asset('lib/images/nike.png',color: Colors.white,),
                // ),
                SizedBox(height: 100,),
                Container(
                  height: 120,
                  alignment: Alignment.center,
                  child: Image.asset(
                    'lib/images/nike.png',
                    color: Colors.white,
                  ),
                ),
                Padding(padding: EdgeInsets.symmetric(horizontal: 25), child: Divider(color: Colors.grey.shade900,),),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    leading: Icon(Icons.home,color: Colors.white,),
                    title: Text("Home",style: TextStyle(color: Colors.white),),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    leading: Icon(Icons.info,color: Colors.white,),
                    title: Text("About",style: TextStyle(color: Colors.white),),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25,bottom: 25),
              child: ListTile(
                leading: Icon(Icons.logout,color: Colors.white,),
                title: Text("Logout",style: TextStyle(color: Colors.white),),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey.shade300,
      bottomNavigationBar: BottomNavBar(
        onTabChange: (value) => onTabChange(value),
      ),
      body: _pages[_selectedIndex],
    );
  }
}