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

   MySnackBar(message, context) {
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message))
    );
  }

  MyALertDialog(message, context) {
      return showDialog(
          context: context,
          builder: (context) {
            return Expanded(
                child: AlertDialog(
                  title: Text('Alert !'),
                  content: Text(message),
                    actions: [
                      TextButton(onPressed: (){
                        MySnackBar("Yes", context);
                        Navigator.of(context).pop();
                        }, child: Text("Yes")),
                      TextButton(onPressed: (){Navigator.of(context).pop();}, child: Text("No")),
                    ],
                ),
            );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
     ButtonStyle buttonStyle = ElevatedButton.styleFrom(
       minimumSize: Size(double.infinity, 50),
       backgroundColor: Colors.blue,
       foregroundColor: Colors.white,
     );

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Zahid"),
        titleSpacing: 40,
        centerTitle: true,
        toolbarHeight: 60,
        backgroundColor: Colors.blue,
        toolbarOpacity: 1,
        elevation: 10,
        actions: [
          IconButton(onPressed: (){MySnackBar("Comments", context);}, icon: Icon(Icons.comment)),
          IconButton(onPressed: (){MySnackBar("Search", context);}, icon: Icon(Icons.search)),
          IconButton(onPressed: (){MySnackBar("Settings", context);}, icon: Icon(Icons.settings)),
          IconButton(onPressed: (){MySnackBar("Email", context);}, icon: Icon(Icons.email)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10,
        child: Icon(Icons.add),
        backgroundColor: Colors.red,
        onPressed: (){
          MySnackBar("Floating Action Button", context);
        },
       ),
      bottomNavigationBar: BottomNavigationBar(currentIndex: 1, items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.message), label: "Contact"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
        onTap: (int index){
          if(index == 0){
            MySnackBar("Home Tab", context);
          }
          if(index == 1){
            MySnackBar("Contact Tab", context);
          }
          if(index == 2){
            MySnackBar("Profile Tab", context);
          }
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
                padding: EdgeInsets.all(0),
                child: UserAccountsDrawerHeader(
                  decoration: BoxDecoration(color: Colors.deepPurple),
                  accountName: Text("Zahid HR"),
                  accountEmail: Text("zahidhr99@gmail.com"),
                  currentAccountPicture: Image.network("https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png"),
                  onDetailsPressed: (){MySnackBar("My Profile", context);},
                )
            ),
            ListTile(leading: Icon(Icons.home), title: Text("Home"), onTap: (){ MySnackBar("Home", context);},),
            ListTile(leading: Icon(Icons.home), title: Text("About"), onTap: (){ MySnackBar("About", context);},),
            ListTile(leading: Icon(Icons.message), title: Text("Contact"), onTap: (){ MySnackBar("Contact", context);},),
            ListTile(leading: Icon(Icons.verified_user), title: Text("Profile"), onTap: (){ MySnackBar("Profile", context);},),
            ListTile(leading: Icon(Icons.phone), title: Text("Phone"), onTap: (){ MySnackBar("Phone", context);},),
            ListTile(leading: Icon(Icons.email), title: Text("Email"), onTap: (){ MySnackBar("Email", context);},),
          ],
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'First Name')),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Last Name')),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Email Address')),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Password')),),
          Padding(padding: EdgeInsets.all(10), child: ElevatedButton(onPressed: (){}, child: Text("Submit"), style: buttonStyle,),)
        ],
      ),
    );
  }

}
