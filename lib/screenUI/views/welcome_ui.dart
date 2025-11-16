import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/screenUI/views/home_ui.dart';

class WelcomeUi extends StatefulWidget {
  const WelcomeUi({super.key});

  @override
  State<WelcomeUi> createState() => _WelcomeUiState();
}

class _WelcomeUiState extends State<WelcomeUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: new BoxDecoration(
                image: new DecorationImage(
                    image: AssetImage("assets/images/group2.png"),
                    fit: BoxFit.cover),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.width * 0.3,
                  ),
                  Image.asset(
                    'assets/images/group1.png',
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
            // Text(data)
            SizedBox(height: MediaQuery.of(context).size.height * 0.05),
            Text(
              'บันทึก',
              style: TextStyle(
                fontSize: 36,
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [
                      Color.fromARGB(255, 66, 150, 144),
                      Color.fromARGB(255, 42, 124, 118),
                    ],
                  ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
              ),
            ),
            Text(
              'รายรับรายจ่าย',
              style: TextStyle(
                fontSize: 36,
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [
                      Color.fromARGB(255, 66, 150, 144),
                      Color.fromARGB(255, 42, 124, 118),
                    ],
                  ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),
            InkWell(
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomeUi(),
                    ));
              },
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 66, 150, 144),
                      Color.fromARGB(255, 42, 124, 118),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Align(
                  child: Text(
                    "เริ่มใช้งานแอปพลิเคชัน",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
