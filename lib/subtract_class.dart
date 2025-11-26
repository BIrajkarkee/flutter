import 'package:flutter/material.dart';

class subtract_class extends StatefulWidget {
  const subtract_class({super.key});

  @override
  State<subtract_class> createState() => _subtract_classState();
}

class _subtract_classState extends State<subtract_class> {
  final firstNumberController = TextEditingController();
  final secondNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SUBTRACTION', style: TextStyle(color: Colors.black),),
        backgroundColor: Color(0xffD34E4E),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.red),
                keyboardType: TextInputType.number,
                controller: firstNumberController,
                decoration: InputDecoration(
                  labelText: 'Enter first number',
                  labelStyle: TextStyle(fontSize: 16, color: Colors.lightBlue),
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
                  labelStyle: TextStyle(fontSize: 16, color: Colors.lightBlue),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 35,),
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
                        final sub = firstNumber - secondNumber;
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Result'),
                              content: Text('The subtraction is $sub'),
                            ));
                      });
                    },

                    child: Text('Subtract numbers', style: TextStyle(color: Colors.grey),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}