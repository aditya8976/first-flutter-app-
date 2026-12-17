
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CounterScreen(),
    );
  }
}
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}
class _CounterScreenState extends State<CounterScreen> {
  int count = 0;
  void increment() {
  setState(() {
    count++;
  });
  }
  void decrement(){
    setState((){
      if (count>0){
      count--;
      }
    }
    );
  }
  void reset(){
    setState(() {
      count=0;
    });
  }
  Color boxcolor=Colors.purple;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(255, 104, 159, 246),
      appBar: AppBar(
        title: const Text('My first flutter App'),
        backgroundColor: const Color.fromARGB(255, 127, 70, 249),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("ADITYA VERMA",style: const TextStyle(fontSize: 30)),
              Text(
                "AJAY KUMAR GARG ENGINEERING COLLEGE",style: const TextStyle(fontSize: 30),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "I LOVE FLUTTER",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color.fromRGBO(239, 36, 36, 1)),

                  ),
                  const Icon(
                    Icons.favorite,
                    color: Color.fromRGBO(239, 36, 36, 1),
                    size: 35,
                  ),
                ],
              ),
              const SizedBox(height: 20,),
              Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-Vuwya6YJ_xeqQvDGCiMI81RlaDFbC8A7AbzynZfdOg&s=10",
              height: 100,
              width: 100,
              fit: BoxFit.cover),

              const SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  setState(() {
                    if (boxcolor==Colors.purple)
                    {
                      boxcolor=Colors.green;
                    }
                    else{
                      boxcolor=Colors.purple;
                    }
                  });
                } ,
                child: Container(
                  height: 120,
                  width: 250,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: boxcolor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(15),
                  margin: const EdgeInsets.all(20),
                  child: const Text(
                    'Flutter Learner',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Count: $count',
                style: const TextStyle(fontSize: 30),
              ),

              const SizedBox(height: 20),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: decrement,
                    child: const Text('Decrease'),
                  ),
                  ElevatedButton(
                    onPressed: increment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 59, 207, 69)
                    ),
                    child: const Text('Increase'),
                  ),
                  OutlinedButton(
                    onPressed: reset,
                    child: const Text('reset',style: TextStyle(color: Color.fromARGB(255, 229, 27, 27)),),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Home'),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Profile'),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Settings'),
                ),
                ],
              ),
              const SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(child: 
                  Container(
                    height: 100,
                    color: Color.fromARGB(255, 25, 223, 65),

                  ), 
                ),
                Expanded(child: 
                  Container(
                    height: 100,
                    color: Color.fromARGB(255, 239, 47, 47),
                  ), 
                ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
