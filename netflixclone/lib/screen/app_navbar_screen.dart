import 'package:flutter/material.dart';
import 'package:netflixclone/screen/home_screen.dart';
import 'package:netflixclone/screen/search_screen.dart';

class AppNavbarScreen extends StatefulWidget {
  const AppNavbarScreen({super.key});

  @override
  State<AppNavbarScreen> createState() => _AppNavbarScreenState();
}

class _AppNavbarScreenState extends State<AppNavbarScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,child:Scaffold(
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.black
          ),
          child: TabBar(tabs: [
            Tab(icon: Icon(Icons.home),text: 'Home',),
            Tab(icon: Icon(Icons.search),text: 'search',),
            Tab(icon: Icon(Icons.photo_library_outlined),text: 'photos',)
          
          ],
          unselectedLabelColor: Colors.grey,
          labelColor: Colors.white,
          ),
        ),
        body: TabBarView(children: [ 
           HomeScreen(),
           SearchScreen(),
           Scaffold(),
        ]),
      ) ,

    );
  }
}