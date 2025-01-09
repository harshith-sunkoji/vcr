import 'package:flutter/material.dart';
import 'package:vcr/studentlogin.dart';

class LoginSelectionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Virtual Classroom',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Logo Section
              Padding(
                padding: EdgeInsets.only(top: screenHeight * 0.05),
                child: Center(
                  child: Image.asset(
                    'assets/logo.png',
                    height: screenHeight * 0.2,
                    width: screenHeight * 0.2,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.05),

              // Card for Login Options
              Container(
                width: screenHeight/2,
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Card Header
                      Container(
                        padding: EdgeInsets.only(top: 8,bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                        ),
                        child: Center(
                          child: Text(
                            'LOGIN TYPE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                
                      SizedBox(height: screenHeight * 0.03),
                
                      // Student Login Button
                     Container( // Add margins around the button
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue, // Match container color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginPage(role: 'Student'),
                        ),
                      );
                    },
                    child: Text(
                      '  Student  ',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                
                
                      SizedBox(height: screenHeight * 0.02),
                
                      // Faculty Login Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue, // Match container color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(role: 'Faculty'),
                            ),
                          );
                        },
                        child: Text(
                          '  Faculty  ',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                
                      SizedBox(height: screenHeight * 0.03),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
