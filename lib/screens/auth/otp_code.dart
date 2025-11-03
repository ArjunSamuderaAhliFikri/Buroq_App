import 'package:flutter/material.dart';

class OTPCode extends StatelessWidget {
  const OTPCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 32, left: 20, right: 20, bottom: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Kode OTP Terkirim",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 1),
                    RichText(
                      text: TextSpan(
                        text:
                            "Masukkan kode OTP yang sudah kami kirimkan ke nomor HP sudah kamu masukkan sebelumnya  ",
                        style: TextStyle(color: Colors.black87, fontSize: 12),
                        children: [
                          TextSpan(
                            text: "+992930",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    Form(
                      // key: _formKey
                      child: Column(
                        spacing: 20,
                        children: <Widget>[
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    hintStyle: TextStyle(
                                      color: Colors.black54,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 11,
                                    ),
                                    labelText: "Kode OTP",
                                    labelStyle: TextStyle(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),

                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                        width: 0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(
                                height: 25,
                                child: TextButton(
                                  onPressed: () {
                                    print("Hello, flutter");
                                  },
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(150),
                                    ),
                                    padding: EdgeInsets.all(0),
                                  ),
                                  child: Text(
                                    "Kirim Ulang",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Transform.translate(
                            offset: Offset(0.0, -13.0),
                            child: Container(
                              width: double.infinity,
                              height: 1.5,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            height: 40,
                            child: TextButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.grey[200],
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    var currentScreen = MediaQuery.of(
                                      context,
                                    ).size;
                                    return Dialog(
                                      alignment: Alignment.center,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 24,
                                        ),
                                        width: 330,
                                        height: 300,
                                        child: Column(
                                          children: [
                                            Text(
                                              "Registed Successfully",
                                              style: TextStyle(
                                                color: Colors.black87,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            SizedBox(height: 32),
                                            Container(
                                              width: 50,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(150),
                                                color: Colors.green,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.green,
                                                    spreadRadius: 3,
                                                  ),
                                                ],
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  Icons.check,
                                                  size: 32,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(top: 24),
                                              child: Text(
                                                "+62*****71",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              margin: EdgeInsets.only(top: 12),
                                              child: Text(
                                                "Nomor HP kamu telah berhasil didaftarkan!",
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            SizedBox(
                                              width: double.infinity,
                                              height: 37,
                                              child: TextButton(
                                                onPressed: () {},
                                                style: TextButton.styleFrom(
                                                  backgroundColor: Colors.green,
                                                ),
                                                child: Text(
                                                  "Continue on Homepage",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Text(
                                "Lanjutkan",
                                style: TextStyle(
                                  color: Colors.black38,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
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
