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
class SecondScreen extends StatelessWidget {
  final String username;
  final String college;
  const SecondScreen({super.key, required this.username,required this.college});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Screen"),
      ),
      body:  Center(
        child: Column(
          children: [
          Text(
          "Welcome, $username !",
          style: TextStyle(
            fontSize: 25,
            color: Colors.purple,
          ),
          ),
          const SizedBox(height: 10),
          Text(
          "$college ",
          style: TextStyle(
            fontSize: 18,
            color: Colors.purple,
          ),textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Image.asset(
            "assets/images/profile.png",
            width: 200,
            height: 200,
            fit: BoxFit.cover,
),
const SizedBox(height: 10),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(onPressed: (){Navigator.pop(context,"Flutter");},style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),child: Text("Button 1",style: TextStyle(color: Colors.white),),),
ElevatedButton(onPressed: (){Navigator.pop(context,"Dart");},style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),child: Text("Button 2",style: TextStyle(color: Colors.white)),),
  ],
),

const SizedBox(height: 10),
TextButton(
  onPressed: () {
    Navigator.pop(context);
  },
  child: const Text("Go Back"),
)
          ]
        ),
        
      ),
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
 Color c=Colors.white;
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
                Align(
              alignment: Alignment.centerLeft,
              child:
                ElevatedButton(onPressed: () async {
  String? result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const SecondScreen(college: "AKGEC",username: "Aditya",),
    ),
  );

  if (result != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Selected: $result"),
      ),
    );
  }
},style: ElevatedButton.styleFrom(alignment: Alignment(0, 0)) ,child: Text("profile",style: TextStyle(fontSize: 12),)),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple,
              ),
              child: 
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/profile.png"),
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
          const SizedBox(height: 10,),  
          Padding(padding:const EdgeInsetsGeometry.directional(start: 40,end: 40),child: Text("bio: Aspiring Software Developer | Learning Flutter & Dart | Engineering Student",textAlign:TextAlign.center, style: TextStyle(color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold,)),),
          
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
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Message button clicked!" ,textAlign:TextAlign.center,style: TextStyle(fontSize: 20),),backgroundColor: Colors.purple,elevation: 0,
                    padding: EdgeInsets.all(10),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
               child: Text("Message",style: TextStyle(color: Colors.purple,fontSize: 15))
              ),
            ],
            
          ),
          const SizedBox(width: 10),
          IconButton(onPressed: (){setState(() {
            like=!like;
            if(like)
            {
              c=Colors.red;
              l++;
            }
            else{
              c=Colors.white;
              l--;
            }
            
          });}, icon: Icon(Icons.favorite, color: c,
                    size: 35, )),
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