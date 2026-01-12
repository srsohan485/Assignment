import 'package:flutter/material.dart';

import '../passwordverifycationpages/forgotpassword.dart';
import 'locationpages/locationpage.dart';
class Alartdailogverify extends StatelessWidget {
  const Alartdailogverify({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Container(
        constraints: BoxConstraints(maxWidth: 400),
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/img_8.png',height: 110,),
            // Dialog Title
            Text(
              "Success",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),

            SizedBox(height: 8),

            // Instruction text
            Text(
              "Your password is succesfully created",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[700],
              ),
            ),

            SizedBox(height: 24),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(270, 40),
                textStyle: const TextStyle(fontSize: 20),

              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Locationpage()),
                );
              },
              child: const Text("Continue",style: TextStyle(color: Colors.white),),
            ),













          ],
        ),
      ),
    );
  }
}
