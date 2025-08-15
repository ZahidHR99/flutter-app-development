import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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

   var MyItems = [
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Hasan"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Reyad"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Babu"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"},
     {"img":"https://images.pexels.com/photos/257360/pexels-photo-257360.jpeg", "title": "Zahid"}
   ];

   mySnackBar(context, msg){
     return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
   }

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       home: Scaffold(
         appBar: AppBar(
           title: Text("Home"),
         ),
        body: ListView.builder(
          itemCount: MyItems.length,
          itemBuilder: (context, index){
            return GestureDetector(
              onTap: (){
                mySnackBar(context, MyItems[index]['title']!);
              },
              child: Container(
                margin: EdgeInsets.all(10),
                width: double.infinity,
                height: 220,
                child: Image.network(MyItems[index]['img']!, fit: BoxFit.fill,),
              ),
            );
          }
        )
       )
     );
  }

}
