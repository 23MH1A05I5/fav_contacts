import 'package:fav_contacts/contact_screen.dart';
import 'package:fav_contacts/fav_screen.dart';
import 'package:flutter/material.dart';


class Home_screen extends StatefulWidget {
  const Home_screen({super.key});

  @override
  State<Home_screen> createState() => _Home_screenState();
}

class _Home_screenState extends State<Home_screen> {
    int _currentindex=0;
    final List<Widget> _screen=[ContactScreen(),FavoriteScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: _screen[_currentindex],
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentindex,
            onTap: (index){
                setState(() {
                  _currentindex=index;
                });
            },
            items: const [
                BottomNavigationBarItem(icon: Icon(Icons.contacts),label: "Contacts"),
                BottomNavigationBarItem(icon: Icon(Icons.favorite),label:"favorite")
            ],
        ),
    );
  }
}