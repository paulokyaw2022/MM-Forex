import 'dart:async';

import 'package:flutter/material.dart';

import 'home_page.dart';


// ---------------------- Splash Screen ----------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);


  @override
  _SplashScreenState createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 600;
          return Center(
            child: Container(
              width: isTablet ? 300 : 150,
              height: isTablet ? 300 : 150,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black12, width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15), // same as container
                child: Image.asset(
                  "assets/icon/MM Forex-logo.png",
                  fit: BoxFit.cover, // makes image cover container
                ),
              ),
            ),
          );

          //   Center(
          //   child: Container(
          //     width: isTablet ? 300 : 150,
          //     height: isTablet ? 300 : 150,
          //     decoration: BoxDecoration(
          //       color: Colors.white,
          //       border: Border.all(color: Colors.black12, width: 2),
          //       borderRadius: BorderRadius.circular(16),
          //     ),
          //     child:  Center(
          //       child: Image.asset("assets/icon/MM Forex-logo.png")
          //       // Text(
          //       //   'MM Forex',
          //       //   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
          //       // ),
          //     ),
          //   ),
          // );
        },
      ),
    );
  }
}