import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class DriverProfile extends StatefulWidget {
  @override
  _DriverProfile createState() => _DriverProfile();
}

class _DriverProfile extends State<DriverProfile> {
  File? _pickedImage; // untuk menyimpan foto yang dipilih user

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);

    if (result != null && result.files.single.path != null) {
      setState(() {
        _pickedImage = File(result.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Informasi Pribadi",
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
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Stack(
                  children: <Widget>[
                    SizedBox(
                      child: CircleAvatar(
                        radius: 45,
                        backgroundImage: _pickedImage != null
                            ? FileImage(_pickedImage!)
                            : null,
                        child: _pickedImage == null
                            ? Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.white70,
                              )
                            : null,
                      ),
                    ),
                    Positioned(
                      bottom: 1,
                      right: 1,
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(150),
                          color: Colors.green,
                        ),
                        child: IconButton(
                          onPressed: pickImage,
                          icon: Icon(Icons.edit, size: 22, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 44),

                SizedBox(
                  child: Column(
                    children: <Widget>[
                      _buildTextFormField("Nama Lengkap", "Nama Lengkap"),
                      SizedBox(height: 12),
                      _buildTextFormField("Nomor HP", "Nomor HP"),
                      SizedBox(height: 12),
                      _buildTextFormField("Provinsi", "Provinsi"),
                      SizedBox(height: 12),
                      _buildTextFormField("Kabupaten", "Kabupaten"),
                      SizedBox(height: 12),
                      _buildTextFormField("Kecamatan", "Kecamatan"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height:
                      32, // beri tinggi agar horizontal ListView tampil sempurna
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Text(
                        "Driver :",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          height: 2.5,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white,
                          border: Border.all(color: Colors.green, width: 1.5),
                        ),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Center(
                          child: Text(
                            "Buroq Jek",
                            style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white,
                          border: Border.all(color: Colors.green, width: 1.5),
                        ),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Center(
                          child: Text(
                            "Buroq Car",
                            style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.w400,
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
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          height: 82.5,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(backgroundColor: Colors.grey.shade400),
            child: Text(
              "Simpan",
              style: TextStyle(
                color: Colors.white54,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildTextFormField(String label, String placeholder) {
  return Container(
    width: double.infinity,
    margin: EdgeInsets.only(top: 4),
    child: SizedBox(
      height: 45,
      child: TextFormField(
        decoration: InputDecoration(
          labelText: placeholder,
          labelStyle: TextStyle(color: Colors.black54, fontSize: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.green, width: 1),
          ),
          suffixIcon: Icon(Icons.cancel, color: Colors.black54, size: 16),
        ),
      ),
    ),
  );
}
