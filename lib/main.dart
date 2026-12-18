import 'package:flutter/material.dart';

void main(){
  runApp (const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false,
      home: ContactsScreen(),);
  }
}
class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  List<String> names = [
  "Aditya Verma",
  "Janhavi",
  "Sushant",
  "Shishank",
  "Umang Yadav",
];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text("My Contacts"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
    ),
    body: ListView(
      children: [
        ListTile(
          leading: CircleAvatar(
            
            backgroundColor: Colors.white,
            foregroundColor: Colors.green,
            child: Icon(Icons.person,size:25,)
          ),
          title: Text("Aditya Verma",style: TextStyle(color: Colors.black,fontSize: 20),),
          subtitle: Text("Flutter Developer"),
          trailing: Icon(Icons.call,color: Colors.green,),
        ),
        ListTile(
          leading: CircleAvatar(
            
            backgroundColor: Colors.white,
            foregroundColor: Colors.green,
            child: Icon(Icons.person,size:25,)
          ),
          title: Text("Janhavi",style: TextStyle(color: Colors.black,fontSize: 20),),
          subtitle: Text("LOML",style: TextStyle(color: Colors.black,fontSize: 12)),
          trailing: Icon(Icons.call,color: Colors.green,),
          
        ),
        ListTile(
          leading: CircleAvatar(
            
            backgroundColor: Colors.white,
            foregroundColor: Colors.green,
            child: Icon(Icons.person,size:25,)
          ),
          title: Text("Sushant",style: TextStyle(color: Colors.black,fontSize: 20),),
          subtitle: Text("DL engineer",style: TextStyle(color: Colors.black,fontSize: 12)),
          trailing: Icon(Icons.call,color: Colors.green ,),
        ),
        ListTile(
          leading: CircleAvatar(
            
            backgroundColor: Colors.white,
            foregroundColor: Colors.green,
            child: Icon(Icons.person,size:25,)
          ),
          title: Text("shishank",style: TextStyle(color: Colors.black,fontSize: 20),),
          subtitle: Text("Prompt Engineer",style: TextStyle(color: Colors.black,fontSize: 12)),
          trailing: Icon(Icons.call,color: Colors.green,),
        ),
        ListTile(
          leading: CircleAvatar(
            
            backgroundColor: Colors.white,
            foregroundColor: Colors.green,
            child: Icon(Icons.person,size:25,)
          ),
          title: Text("Umang Yadav",style: TextStyle(color: Colors.black,fontSize: 20),),
          subtitle: Text("Data analytics",style: TextStyle(color: Colors.black,fontSize: 12)),
          trailing: Icon(Icons.call,color: Colors.green,),
        )
      ],
    ),
    );
  }
}