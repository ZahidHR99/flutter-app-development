import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Fragment/ContactFragment.dart';
import 'Fragment/EmailFragment.dart';
import 'Fragment/HomeFragment.dart';
import 'Fragment/SearchFragment.dart';

main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(primaryColor: Colors.amber),
        darkTheme: ThemeData(primaryColor: Colors.red),
        color: Colors.blue,
        home: HomeActivity()

    );
  }
}

class HomeActivity extends StatelessWidget{
   HomeActivity({super.key});
   
   mySnackBar(context, msg){
     return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
   }

  @override
  Widget build(BuildContext context) {
     return DefaultTabController(
         length: 8,
         child: Scaffold(
           appBar: AppBar(
             title: Text("My App"),
             bottom: TabBar(
                 isScrollable: true,
                 tabs: [
                   Tab(icon: Icon(Icons.home),text: 'Home',),
                   Tab(icon: Icon(Icons.search),text: 'Search',),
                   Tab(icon: Icon(Icons.settings),text: 'Settings',),
                   Tab(icon: Icon(Icons.email),text: 'Email',),
                   Tab(icon: Icon(Icons.contact_mail),text: 'Contact',),
                   Tab(icon: Icon(Icons.person),text: 'Person',),
                   Tab(icon: Icon(Icons.account_balance),text: 'Account Balance',),
                 ]),
           ),
           body: TabBarView(children: [
             HomeFragment(),
             SearchFragment(),
             EmailFragment(),
             ContactFragment(),
           ]),
         )
     );
  }

}
