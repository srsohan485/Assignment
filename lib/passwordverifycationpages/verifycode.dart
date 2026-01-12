import 'dart:async';

import 'package:assignment/alartdailogverify.dart';
import 'package:flutter/material.dart';
class Verifycode extends StatefulWidget {
  // final String email;
  const Verifycode({super.key});  //, required this.email

  @override
  State<Verifycode> createState() => _VerifycodeState();
}

class _VerifycodeState extends State<Verifycode> {
  final TextEditingController _digit1 = TextEditingController();
  final TextEditingController _digit2 = TextEditingController();
  final TextEditingController _digit3 = TextEditingController();
  final TextEditingController _digit4 = TextEditingController();
  // Timer
  int _seconds = 12;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _seconds = 12;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }
  @override
  void dispose() {
    _digit1.dispose();
    _digit2.dispose();
    _digit3.dispose();
    _digit4.dispose();
    _timer?.cancel();
    super.dispose();
  }

  // OTP check function
  void verifyOTP() {
    String otp =
        _digit1.text + _digit2.text + _digit3.text + _digit4.text;

    if (otp.length < 4) {
      // OTP incomplete, timer continues
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter complete 4-digit code")),
      );
      return;
    }

    // উদাহরণ: OTP ঠিক হলে dialog দেখাবে
    if (otp == "1234") { // তুমি এখানে server/logic অনুযায়ী change করতে পারো
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Success"),
            content: Text("OTP verified for "),//${widget.email}
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  // চাইলে এখানে next page এ navigate করতে পারো
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    } else {
      // OTP ভুল হলে
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect OTP, try again")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Verify Code",
                style: TextStyle(fontSize: 25),
              ),
              const SizedBox(height: 10),
              Text(
                "Please enter the code we just sent to email pristia@gmail.com",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18,),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  otpTextField(_digit1),
                  const SizedBox(width: 10),
                  otpTextField(_digit2),
                  const SizedBox(width: 10),
                  otpTextField(_digit3),
                  const SizedBox(width: 10),
                  otpTextField(_digit4),
                ],
              ),
              const SizedBox(height: 20),

              // Resend Timer / Button
              Text(
                _seconds > 0
                    ? "Resend code in : $_seconds"
                    : "Didn't receive code? Tap to resend",
                style: TextStyle(
                  fontSize: 14,
                  color: _seconds > 0 ? Colors.grey : Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Verify Button
              ElevatedButton(
                onPressed: (){Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>Alartdailogverify()));
                  },//verifyOTP
                child: const Text("Verify OTP"),
              ),
            ],

          ),
        ),
      ),
    );
  }

}
Widget otpTextField(TextEditingController controller) {
  return SizedBox(
    width: 50,
    height: 50,
    child: TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 1,
      decoration: InputDecoration(
        counterText: "",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  );
}

