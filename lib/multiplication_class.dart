import 'package:flutter/material.dart';

class multiplication_class extends StatefulWidget {
  const multiplication_class({super.key});

  @override
  State<multiplication_class> createState() => _multiplication_classState();
}

class _multiplication_classState extends State<multiplication_class> {
  final firstNumberController = TextEditingController();
  final secondNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MULTIPLICATION', style: TextStyle(color: Colors.blueGrey),),
        backgroundColor: Color(0xffD34E4E),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.red),
                keyboardType: TextInputType.number,
                controller: firstNumberController,
                decoration: InputDecoration(
                  labelText: 'Enter first number',
                  labelStyle: TextStyle(fontSize: 16, color: Colors.black),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.red),
                keyboardType: TextInputType.number,
                controller: secondNumberController,
                decoration: InputDecoration(
                  labelText: 'Enter second number',
                  labelStyle: TextStyle(fontSize: 19, color: Colors.brown),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 45,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      final firstNumber =
                          int.tryParse(firstNumberController.text) ?? 0;
                      final secondNumber =
                          int.tryParse(secondNumberController.text) ?? 0;
                      setState(() {
                        final mul = firstNumber * secondNumber;
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Result'),
                              content: Text('The multiplication is $mul'),
                            ));
                      });
                    },

                    child: Text('Multiply numbers', style: TextStyle(color: Colors.blueGrey),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}