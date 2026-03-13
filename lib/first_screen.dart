import 'package:flutter/material.dart';
import 'package:practice_wlsf/fourth_screen.dart';
import 'package:practice_wlsf/second_screen.dart';
import 'package:practice_wlsf/third_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Color.fromARGB(255, 173, 205, 232),

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          centerTitle: true,
          elevation: 4,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),

        tabBarTheme: TabBarThemeData(
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 6,
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          labelStyle: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text('HANDS ON'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.music_note), text: 'MUSIC SCREEN'),
                Tab(icon: Icon(Icons.alarm), text: 'SET ALARM'),
                Tab(text: 'FORMS', icon: Icon(Icons.person)),
              ],
            ),
          ),

          body: TabBarView(
            children: [
              SecondScreen(),
              ThirdScreen(),
              FourthScreen(),

              // Center(child: Text('THIS IS OUR MUSIC SCREEN')),
            ],
          ),
        ),
      ),
    );
  }
}
