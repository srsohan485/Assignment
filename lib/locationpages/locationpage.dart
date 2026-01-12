import 'package:assignment/product_list.dart';
import 'package:flutter/material.dart';

import 'currentlocation.dart';
class Locationpage extends StatefulWidget {
  const Locationpage({super.key});

  @override
  State<Locationpage> createState() => _LocationpageState();
}

class _LocationpageState extends State<Locationpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue.shade50,
                Colors.white,
              ],
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/images/img_6.png',height: 70,),
                  Text("Enable Location",style: TextStyle(fontSize: 25),),
                  // Welcome Back Text
                  Text('Kindly allow us to access your location to provide you with suggestions for nearby salons',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                    ),
                  ),SizedBox(height: 10,),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(270, 40),
                      textStyle: const TextStyle(fontSize: 20),

                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Carentlocation()),
                      );
                    },
                    child: const Text("Enable"),
                  ),SizedBox(height: 10,),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductListPage()), // NextPage-এ যাবে
                      );
                    },
                    child: const Text(
                      "Skip,Not Now",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black, // text color
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),


                ],
              ),
            ),


          ),

        ),
      ),
    );
  }
}
