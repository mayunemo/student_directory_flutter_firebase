import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:student_directory_flutter/studentdirectory.dart';

class Splashs extends StatelessWidget {
  const Splashs({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 7), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Studentdirectorys()),
      );
    });
    return Scaffold(body: Center(child: Lottie.asset("assets/Pink Choose.json"),),);
  }
}