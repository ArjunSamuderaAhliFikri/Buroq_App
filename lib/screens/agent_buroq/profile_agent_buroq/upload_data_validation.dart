import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadDataValidation extends StatefulWidget {
  @override
  _UploadDataValidation createState() => _UploadDataValidation();
}

class _UploadDataValidation extends State<UploadDataValidation> {
  File? _currentImage;

  Future<void> pickImage() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);

    if (result != null && result.files.single.path != null) {
      setState(() {
        _currentImage = File(result.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Unggah Foto SIM",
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              InkWell(
                onTap: () {
                  pickImage();
                },
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black87, width: 1.5),
                  ),
                  child: Center(
                    child: _currentImage != null
                        ? Image.file(_currentImage!, fit: BoxFit.contain)
                        : const Icon(
                            Icons.image,
                            size: 52,
                            color: Colors.black38,
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 18),
              _buildUploadImage(),

              const SizedBox(height: 28),

              _buildFormSIM(),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: double.infinity,
                height: 48,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Simpan",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.green, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Kembali",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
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

Widget _buildFormSIM() {
  return SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          "Isi data yang dibutuhkan sesuai dengan dokumen anda",
          style: TextStyle(color: Colors.red, fontSize: 12),
        ),

        const SizedBox(height: 8),

        SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Nomor SIM",
              hintStyle: TextStyle(
                color: Colors.black54,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 1.25),
              ),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 1.25),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Tanggal Masa Aktif",
              hintStyle: TextStyle(
                color: Colors.black54,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 1.25),
              ),

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 1.25),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildUploadImage() {
  return SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          height: 40,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              side: const BorderSide(color: Colors.black54, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Unggah Foto Diri",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          height: 40,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              side: const BorderSide(color: Colors.black54, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Ambil Gambar",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
