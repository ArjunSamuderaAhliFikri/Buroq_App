import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class PersonalInformation extends StatefulWidget {
  @override
  _PersonalInformation createState() => _PersonalInformation();
}

class _PersonalInformation extends State<PersonalInformation> {
  String _currentProfileUser = 'assets/images/default-profile.jpg';

  bool isMan = true;

  late String currentGender;

  @override
  void initState() {
    super.initState();
    currentGender = isMan ? "Laki-laki" : "Perempuan";
  }

  void handleChangeGender(gender) {
    setState(() {
      isMan = (gender == "Laki-laki");
      currentGender = isMan ? "Laki-laki" : "Perempuan";
    });
    print(isMan);
    print(currentGender);
  }

  Future<void> pickFileImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null && result.files.isNotEmpty) {
        PlatformFile file = result.files.first;

        setState(() {
          _currentProfileUser = file.path ?? _currentProfileUser;
        });

        print('File name: ${file.name}');
        print('File size: ${file.size} bytes');
        print('File path: ${file.path}');
      } else {
        print("User canceled picking a photo!");
      }
    } catch (e) {
      print("Error picking file: $e");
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
              spacing: 12,
              children: <Widget>[
                Stack(
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(150),
                      child: Image.asset(
                        width: 110,
                        height: 110,
                        _currentProfileUser,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 1,
                      right: 1,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(150),
                          color: Colors.green,
                        ),
                        child: IconButton(
                          onPressed: pickFileImage,
                          icon: Icon(Icons.edit, size: 28, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                _buildTextFormField("Nama Lengkap", "Masukkan Nama Lengkap"),
                _buildTextFormField("Email", "example@gmail.com"),
                _buildTextFormField("Tanggal Lahir", "01/01/1970"),

                const SizedBox(height: 6),

                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: <Widget>[
                      const Text(
                        "Jenis Kelamin",
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            width: 165,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.black38,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Checkbox(
                                  value: isMan == true,
                                  onChanged: (newState) {
                                    handleChangeGender("Laki-laki");
                                  },
                                ),

                                Text(
                                  "Laki-laki",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            width: 165,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.black38,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Checkbox(
                                  value: isMan == false,
                                  onChanged: (newState) {
                                    handleChangeGender("Perempuan");
                                  },
                                ),

                                Text(
                                  "Perempuan",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
              "Save",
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

Widget _buildGenderOption(String defaultGender, String newGender) {
  return Container(
    width: 165,
    height: 50,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.black38, width: 2),
    ),
    child: Row(
      children: <Widget>[
        Checkbox(
          value: defaultGender == newGender ? true : false,
          onChanged: (newState) {
            newGender = defaultGender;

            bool isChanged = newGender == defaultGender;

            print(newGender);
            print(isChanged);
          },
        ),

        Text(
          defaultGender,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

Widget _buildTextFormField(String label, String placeholder) {
  return Container(
    width: double.infinity,
    margin: EdgeInsets.only(top: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),

        SizedBox(
          height: 47.5,
          child: TextFormField(
            decoration: InputDecoration(
              labelText: placeholder,
              labelStyle: TextStyle(color: Colors.black54, fontSize: 12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.green, width: 2),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
