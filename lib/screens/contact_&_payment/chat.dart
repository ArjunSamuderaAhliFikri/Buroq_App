import 'package:flutter/material.dart';

class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pesan",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: <Widget>[
              _buildMessage(true),
              _buildMessage(false),
              _buildMessage(false),
              _buildMessage(false),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 4,
            children: <Widget>[
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.camera, size: 28, color: Colors.black87),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.image, size: 28, color: Colors.black87),
              ),

              Container(
                width: 280,
                margin: EdgeInsets.only(left: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Masukkan Pesan",
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      filled: true,
                      fillColor: Colors.blueGrey[50],
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.only(top: 12, left: 8),
                      suffixIcon: Icon(Icons.send, size: 16),
                      suffixIconColor: Colors.black54,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildMessage(bool isYou) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 12),
    child: Row(
      mainAxisAlignment: isYou
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 20,
      children: [
        isYou
            ? const SizedBox()
            : Container(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87, width: 2.5),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(
                  Icons.person_outline,
                  size: 36,
                  color: Colors.black87,
                ),
              ),

        SizedBox(
          width: 270,
          child: Column(
            spacing: 6,
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  color: isYou ? Colors.green : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Text(
                  "Lorem Ipsum sit amert dolor hello world dan ketika pasti terjadi dimana saj dan kapan saja",
                  style: TextStyle(
                    color: isYou ? Colors.white : Colors.black87,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 1),

              Row(
                mainAxisAlignment: isYou
                    ? MainAxisAlignment.end
                    : MainAxisAlignment.start,
                spacing: 12,
                children: <Widget>[
                  isYou
                      ? Icon(Icons.done_all, size: 20, color: Colors.black54)
                      : const SizedBox(),
                  Text(
                    "06.52 PM",
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        isYou
            ? Container(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black87, width: 2.5),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(
                  Icons.person_outline,
                  size: 36,
                  color: Colors.black87,
                ),
              )
            : const SizedBox(),
      ],
    ),
  );
}
