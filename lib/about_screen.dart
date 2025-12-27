import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About'),
        backgroundColor: Color(0xFF8D6E63),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/todo.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFFFFF3E0).withOpacity(0.92),
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Icon(
                      Icons.check_circle,
                      size: 80,
                      color: Color(0xFF6D4C41),
                    ),
                  ),

                  SizedBox(height: 20),

                  Center(
                    child: Text(
                      'Task Manager App',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),

                  Text(
                    'This app helps you manage your daily tasks efficiently. '
                    'You can add tasks, mark them as completed, and keep track '
                    'of your productivity in a simple and clean interface.',
                    style: TextStyle(
                      fontSize: 22,
                      color: Color(0xFF6D4C41),
                    ),
                  ),

                  SizedBox(height: 24),

                  Text(
                    'Features:',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5D4037),
                    ),
                  ),

                  SizedBox(height: 10),

                  _buildFeature('Add new tasks'),
                  _buildFeature('Mark tasks as completed'),
                  _buildFeature('Delete tasks'),
            

                  SizedBox(height: 30),

                  Center(
                    child: Text(
                      '© 2025 All rights reserved',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.brown,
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

  Widget _buildFeature(String text) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle_outline, color: Color(0xFF6D4C41)),
        SizedBox(width: 6),
        Expanded( 
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              color: Color(0xFF6D4C41),
            ),
            softWrap: true,
          ),
        ),
      ],
    ),
  );
}
}
