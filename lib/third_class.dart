import 'package:flutter/material.dart';

class third_class extends StatefulWidget {
  const third_class({super.key});

  @override
  State<third_class> createState() => _third_classState();
}

class _third_classState extends State<third_class> {
  final FirstNumberController = TextEditingController();
  final SecondNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Monday Class'),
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
                keyboardType: TextInputType.number,
                controller: FirstNumberController,
                style: TextStyle(fontSize: 10, color: Colors.green),
                decoration: InputDecoration(
                  labelText: 'Enter your numbers',
                  labelStyle: TextStyle(fontSize: 16, color: Colors.blue),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: SecondNumberController,
                style: TextStyle(fontSize: 10, color: Colors.green),
                decoration: InputDecoration(
                  labelText: 'Enter your numbers',
                  labelStyle: TextStyle(fontSize: 16, color: Colors.blue),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 40,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {
                      final FirstNumber =
                      int.tryParse(FirstNumberController.text) ?? 0;
                      final SecondNumber =
                          int.tryParse(SecondNumberController.text) ?? 0;
                      setState(() {
                        final sum = FirstNumber + SecondNumber;
                        showDialog(context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Result'),
                              content: Text('The sum is $sum'),
                            )
                        );
                      });
                    },
                  child: Text('add numbers')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
