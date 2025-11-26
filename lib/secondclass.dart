import 'package:flutter/material.dart';

class secondclass extends StatefulWidget {
  const secondclass ({super.key});

  @override
  State<secondclass> createState() => _State();
}

class _State extends State<secondclass> {
  int value = 0;
  void decrement (){
    if (value > 0){
      setState(() {
        value --;
      });
    }
    else{
      print('value cannot be zero');
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My App', style: TextStyle(
            fontSize: 252,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            color: Colors.blueGrey)
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text('The value is $value', style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.red)
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.all(10),
                    elevation: 0,
                    shape: CircleBorder(),
                  ),
                    onPressed: () {
                   setState(() {
                     value = value +1;
                   });
                    }, child: Icon(Icons.add, size: 30, color: Colors.green,)),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.all(10),
                      elevation: 0,
                      shape: CircleBorder(),
                    ),
                    onPressed: () {
                      decrement();
                    }, child: Icon(Icons.add, size: 30, color: Colors.orange ,))

              ],
            ),
          ],
        ),
      ),
    );
  }
}