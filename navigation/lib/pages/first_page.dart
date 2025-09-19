import 'package:flutter/material.dart';
import 'package:navigation/pages/home_page.dart';
import 'package:navigation/pages/profile_page.dart';
import 'package:navigation/pages/settings_page.dart';

class FirstPage extends StatefulWidget {
  FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  int _selectedIndex = 0;

  List _pages = [HomePage(),ProfilePage(),SettingsPage()];

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text("First page", style: TextStyle(color: Colors.white,),)),
          backgroundColor: Colors.deepPurple,
        ),
        drawer: Drawer(
          child: Column(
            children: [
              DrawerHeader(
                child: Icon(Icons.favorite, size: 48,)
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("H O M E"),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/home');
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("S E T T I N G S"),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/settings');
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          // currentIndex: _selectedIndex,
          onTap: choosePage,
          items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ]),
        body: _pages[_selectedIndex], 
        // Center(
        //   child: ElevatedButton(onPressed: (){
        //     // Navigator.push(
        //     //     context, 
        //     //     MaterialPageRoute(
        //     //       builder: (context) => SecondPage(),
        //     //     ),
        //     // );
        //     Navigator.pushNamed(context, '/SecondPage');
        //   }, child: Text("Second Page"),),
        // )
    );
  }

  void choosePage(int value) {
    setState(() {
      _selectedIndex = value;
    });
  }
}