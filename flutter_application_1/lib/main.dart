import 'package:flutter/material.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Profileapp(),
    );
    
  }
}
class Profileapp extends StatefulWidget {
  const Profileapp({super.key});

  @override
  State<Profileapp> createState() => _ProfileappState();
}

class _ProfileappState extends State<Profileapp> {
 bool isFollowing = false;
 int followers=120;
 int l=0;
 bool like= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 252, 252, 252),
      appBar: AppBar(
          title: const Text("PROFILE"),
      ),

      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: 
            Container(
              height: 400,
              color: Color.fromARGB(255, 207, 156, 230),
            child: Column(
              children: [
            CircleAvatar(
            radius: 40,
            backgroundColor: Colors.purple,
            child: 
            const Icon(
              Icons.person,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 10),
          Text("Aditya Verma",style: TextStyle(
            color: Color.fromARGB(255, 71, 19, 71),
            fontSize: 30,
            fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text("Flutter Learner",style: TextStyle(
            color: Color.fromARGB(255, 71, 19, 71),
            fontSize: 15,
          ),
          ),
          const SizedBox(height: 5),
          Text("Ajay kumar garg engineering college",style: TextStyle(
            color: Color.fromARGB(255, 71, 19, 71),
            fontSize: 15,
          ),
          ),
          const SizedBox(height: 20,),
          Text("followers: $followers",style: TextStyle(color: Colors.white,
          fontSize:25,fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isFollowing = !isFollowing;
                        if (isFollowing)
                        {
                          followers++;
                        }
                        else
                        {
                          followers--;
                        }

                      });
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          isFollowing ? "Following" : "Follow",
                        ),

                        if (isFollowing)
                          const Padding(
                            padding: EdgeInsets.only(left: 5),
                            child: Icon(
                              Icons.check_circle,
                              size: 18,
                            ),
                          ),
                      ]
                    )
              ),
              const SizedBox(width: 10),
              ElevatedButton(onPressed: (){
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
               child: Text("Message",style: TextStyle(color: Colors.purple,fontSize: 15))
              ),
            ],
            
          ),
          IconButton(onPressed: (){}, icon: Icon(Icons.favorite,)),
          Text("$l",style: TextStyle(color: Colors.white,fontSize: 20)),
        
              ],
            )
            ))
          ],
    
          ),
          
          

          ),
    );  
  }
}