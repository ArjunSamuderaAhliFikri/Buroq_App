import 'package:flutter/material.dart';

class Call extends StatelessWidget {
  const Call({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Terhubung",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87, width: 12),
                  borderRadius: BorderRadius.circular(150),
                ),

                child: Icon(Icons.person_2_rounded, size: 238),
              ),

              const SizedBox(height: 36),

              SizedBox(
                width: 280,
                child: Text(
                  "Arjun Samudera Ahli Fikri",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 14),

              Flexible(
                child: Text(
                  "00.01",
                  style: TextStyle(color: Colors.black54, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),

              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 72),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 36,
                  children: <Widget>[
                    Ink(
                      padding: EdgeInsets.all(7),
                      decoration: ShapeDecoration(
                        color: Colors.grey, // Your desired background color
                        shape:
                            CircleBorder(), // Or RoundedRectangleBorder, etc.
                      ),
                      child: IconButton(
                        icon: Icon(Icons.speaker, size: 32),
                        color: Colors.white, // Color of the icon itself
                        onPressed: () {
                          // Handle button press
                        },
                      ),
                    ),
                    Ink(
                      padding: EdgeInsets.all(7),
                      decoration: ShapeDecoration(
                        color: Colors.grey, // Your desired background color
                        shape:
                            CircleBorder(), // Or RoundedRectangleBorder, etc.
                      ),
                      child: IconButton(
                        icon: Icon(Icons.mic, size: 32),
                        color: Colors.white, // Color of the icon itself
                        onPressed: () {
                          // Handle button press
                        },
                      ),
                    ),
                    Ink(
                      padding: EdgeInsets.all(7),
                      decoration: ShapeDecoration(
                        color: Colors.red, // Your desired background color
                        shape:
                            CircleBorder(), // Or RoundedRectangleBorder, etc.
                      ),
                      child: IconButton(
                        icon: Icon(Icons.call_end, size: 32),
                        color: Colors.white, // Color of the icon itself
                        onPressed: () {
                          // Handle button press
                        },
                      ),
                    ),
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
