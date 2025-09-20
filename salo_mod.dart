import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Loader(),
    );
  }
}

// Changed to StatefulWidget
class Loader extends StatefulWidget {
  @override
  _LoaderState createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  double progressValue = 0.0;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    // Auto increase progress
    timer = Timer.periodic(Duration(milliseconds: 300), (Timer t) {
      setState(() {
        if (progressValue < 1.0) {
          progressValue += 0.1;
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Determinate Progress Indicator'),
        backgroundColor: Color.fromARGB(255, 240, 174, 215),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Progress: ${(progressValue * 100).toInt()}%"),
            SizedBox(height: 20),
            CircularProgressIndicator(
              value: progressValue, // determinate
              backgroundColor: const Color.fromARGB(255, 236, 116, 218),
              valueColor: AlwaysStoppedAnimation(
                const Color.fromARGB(255, 218, 37, 157),
              ),
              strokeWidth: 20,
            ),
            SizedBox(height: 20),
            LinearProgressIndicator(
              value: progressValue, // determinate
              backgroundColor: const Color.fromARGB(255, 202, 123, 167),
              valueColor: AlwaysStoppedAnimation(
                const Color.fromARGB(255, 155, 105, 135),
              ),
              minHeight: 20,
            ),
          ],
        ),
      ),
    );
  }
}
