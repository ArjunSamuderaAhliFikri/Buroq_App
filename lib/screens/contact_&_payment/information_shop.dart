import 'package:flutter/material.dart';

class InformationShop extends StatelessWidget {
  const InformationShop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Informasi Toko",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              _buildInterfaceLocation(),

              const SizedBox(height: 24),

              _buildShopDescription(),

              const SizedBox(height: 16),

              _buildOpenScheduleShop(),

              const SizedBox(height: 18),

              _buildListNumberPhoneOwner(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildListNumberPhoneOwner() {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border(top: BorderSide(width: 1, color: Colors.black54)),
    ),
    padding: EdgeInsets.only(top: 16),
    child: Column(
      spacing: 10,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Nomor Telepon",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),

              Text(
                "089505489692",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildOpenScheduleShop() {
  return Column(
    spacing: 10,
    children: [
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Senin",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              ":   09.00 - 24.00",
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
          ],
        ),
      ),
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Senin",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              ":   09.00 - 24.00",
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
          ],
        ),
      ),
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Senin",
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              ":   09.00 - 24.00",
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildShopDescription() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.only(bottom: 18),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.black54, width: 1)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(
          "Tentang Toko",
          style: TextStyle(
            color: Colors.grey[600],

            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),

        Text(
          "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown",
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    ),
  );
}

Widget _buildInterfaceLocation() {
  return Container(
    width: double.infinity,
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: double.infinity,
            height: 150,
            color: Colors.blueGrey,
          ),
        ),

        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Icon(Icons.location_on, size: 18, color: Colors.black87),
              Text(
                "Jalan Raya Dhoho No.717",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
