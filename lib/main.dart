import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_screen.dart';
import 'package:to_do_list/task_provider.dart';
import 'main_screen.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (_) =>TaskProvider(),
      child:TodoApp(),
    ),
  );
}
class TodoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      theme: ThemeData(
        fontFamily: 'Caveat',

        // AppBar theme
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF8D6E63),
          titleTextStyle: TextStyle(
            fontFamily: 'Caveat',
            fontSize: 36,
            color: Colors.white, 
          ),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),

        // Floating button theme
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFD7CCC8),
          foregroundColor: Color(0xFF6D4C41),
        ),

        
        textTheme: TextTheme(
          titleLarge: TextStyle(
            color: Colors.white,   
            fontSize: 30,
          ),
          bodyLarge: TextStyle(
            color: Color(0xFF6D4C41), 
            fontSize: 25,
          ),
          bodyMedium: TextStyle(
            color: Color(0xFF6D4C41),
            fontSize: 30,
          ),
        ),
      ),
      home: MainScreen(),
    );
  }
}
