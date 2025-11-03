import 'package:flutter/material.dart';

class DriverValidation extends StatelessWidget {
  const DriverValidation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            children: [
              _buildValidation("Data Surat Keterangan Pengamal", "Complete"),
              const SizedBox(height: 16),
              _buildValidation("Data SKCK", "Failed"),
              const SizedBox(height: 16),
              _buildValidation("Data SIM", "Not Filled"),
              const SizedBox(height: 16),
              _buildValidation("Data STNK", "Not Filled"),
              const SizedBox(height: 16),
              _buildValidation("Data Kartu Keluarga", "Not Filled"),
              const SizedBox(height: 16),
              _buildValidation("Data Kartu Tanda Penduduk", "Not Filled"),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 40,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text(
                    "Simpan",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.green, width: 2),
                  ),
                  child: const Text(
                    "Bantuan",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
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

Widget _buildValidation(String title, String statusValidation) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        height: statusValidation == "Not Filled" ? 55 : 50,
        decoration: BoxDecoration(
          color: statusValidation == "Not Filled"
              ? Colors.white
              : statusValidation == "Complete"
              ? Colors.green
              : Colors.red,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color:
                (statusValidation == "Not Filled" ||
                    statusValidation == "Complete")
                ? Colors.green
                : Colors.red,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: statusValidation == "Not Filled"
                      ? Colors.black87
                      : Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              statusValidation == "Not Filled"
                  ? Icons.add_outlined
                  : statusValidation == "Complete"
                  ? Icons.check_rounded
                  : Icons.cancel_outlined,
              color: statusValidation == "Not Filled"
                  ? Colors.black87
                  : Colors.white,
              size: 16,
            ),
          ],
        ),
      ),
      if (statusValidation == "Failed") ...[
        const SizedBox(height: 6),
        const Text(
          "Data anda belum valid. Perbarui data anda!",
          style: TextStyle(color: Colors.red, fontSize: 11),
        ),
      ],
    ],
  );
}
