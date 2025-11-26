import 'package:flutter/material.dart';

class IdentityCardView extends StatefulWidget {
  const IdentityCardView({super.key});

  @override
  State<IdentityCardView> createState() => _IdentityCardViewState();
}

class _IdentityCardViewState extends State<IdentityCardView> {
  textWidget(String title, String subtitle){
    return RichText(
        text: TextSpan(
            text: title,
            style: TextStyle(
                color: Colors.black,
                fontSize: 16
            ),
            children: [
              TextSpan(
                  text: subtitle,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  )
              )
            ]
        )
    );

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Card', style: TextStyle(
            color: Colors.blueAccent, fontSize: 22
        ),),
      ),
      body: Center(
        child: Container(
          height: 200,
          width: double.infinity,
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: Colors.white38,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: Colors.blueAccent,
                  width: 2
              )
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/suhan.png'),
                      fit: BoxFit.cover,
                    ),
                    // shape: BoxShape.circle,
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              SizedBox(width: 20),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    textWidget('Name:', ' Cat Kumar'),
                    textWidget('Age:' ,' 20'),
                    textWidget('Address:' ,'  College'),
                    textWidget('Level: ' ,' BCA'),
                    textWidget('Phone: ', ' 9800000000'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}