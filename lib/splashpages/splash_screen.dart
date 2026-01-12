import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'nextpage.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();

}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin{
  late Timer _timer;
  int _dotIndex = 0;
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    _timer = Timer.periodic(Duration(milliseconds: 500), (timer) {  //dot indecator
      setState(() {
        _dotIndex = (_dotIndex + 1) % 3;
      });
    });

    Future.delayed(Duration(seconds: 5),(){
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => Nextpage())
      );
    });
  }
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/images/img.png',height: 80,),
                Text("Theory test in my language",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                // Welcome Back Text
                Text('I must write the real test will be in English language and this app just helps you to understand the materials in your language',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildDot(0),
                    buildDot(1),
                    buildDot(2),
                  ],
                ),
              ],
            ),


          ),

        ),
      ),
    );
  }

  Widget buildDot(int index) {  //dot indecator
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6),
      width: _dotIndex == index ? 14 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: _dotIndex == index ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

