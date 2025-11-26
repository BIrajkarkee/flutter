import 'package:flutter/material.dart';

class Swastikclass extends StatelessWidget {
  const Swastikclass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hey Buddy!!',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.blue,)
        ),
      ),
      body: Center(child: Text('Light weight..'),),
    );
  }
}