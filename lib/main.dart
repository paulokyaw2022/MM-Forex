


import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myanmardailyapp/provider/data_provider.dart';
import 'package:myanmardailyapp/view/home_page.dart';
import 'package:myanmardailyapp/view/splash_screen.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const ForexApp());
}


class ForexApp extends StatelessWidget {
  const ForexApp({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ForexProvider()..fetchAll(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CBM Forex',
        theme: ThemeData(
// White-only theme for backgrounds/cards. Text uses default contrast for readability.
          scaffoldBackgroundColor: Colors.white,
          cardColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
            titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}