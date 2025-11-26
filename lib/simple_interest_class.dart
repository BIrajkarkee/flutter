import 'package:flutter/material.dart';

class simple_interest_class extends StatefulWidget {
  const simple_interest_class({super.key});

  @override
  State<simple_interest_class> createState() => _simple_interest_classState();
}

class _simple_interest_classState extends State<simple_interest_class> {
  final principalController = TextEditingController();
  final timeController = TextEditingController();
  final rateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SIMPLE INTEREST', style: TextStyle(color: Colors.blueGrey),),
        backgroundColor: Color(0xffD34E4E),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.red),
                keyboardType: TextInputType.number,
                controller: principalController,
                decoration: InputDecoration(
                  labelText: 'Enter Principal',
                  labelStyle: TextStyle(fontSize: 16, color: Colors.black),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 25,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.red),
                keyboardType: TextInputType.number,
                controller: timeController,
                decoration: InputDecoration(
                  labelText: 'Enter Time',
                  labelStyle: TextStyle(fontSize: 14, color: Colors.black),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                //style: TextStyle(fontSize: 18, color: Colors.green),
                keyboardType: TextInputType.number,
                controller: rateController,
                decoration: InputDecoration(
                  labelText: 'Enter Rate',
                  labelStyle: TextStyle(fontSize: 14, color: Colors.black),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 50,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      final principal =
                          int.tryParse(principalController.text) ?? 0;
                      final time =
                          int.tryParse(timeController.text) ?? 0;
                      final rate =
                          int.tryParse(rateController.text) ?? 0;
                      setState(() {
                        final si = (principal * time * rate)/100;
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Result'),
                              content: Text('The simple interest is $si'),
                            ));
                      });
                    },

                    child: Text('Calculate', style: TextStyle(color: Colors.white),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}