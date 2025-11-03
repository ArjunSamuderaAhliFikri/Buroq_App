import 'package:flutter/material.dart';

class Location extends StatelessWidget {
  const Location({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tentukan Lokasi",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: <Widget>[
              _buildSetLocation(),

              const SizedBox(height: 20),

              _buildHistoryLocation(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildHistoryLocation() {
  return Container(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 34,
          child: TextButton.icon(
            onPressed: () {},
            icon: Icon(Icons.maps_ugc, size: 14, color: Colors.green),
            label: Text(
              "Pilih lokasi lewat peta",
              style: TextStyle(color: Colors.green, fontSize: 14),
            ),
            style: TextButton.styleFrom(
              side: const BorderSide(color: Colors.green, width: 1.5),
            ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 32,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                margin: EdgeInsets.only(right: 12),
                child: TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.home, size: 18, color: Colors.green),
                  label: Text(
                    "Rumah",
                    style: TextStyle(color: Colors.green, fontSize: 12),
                  ),
                  style: TextButton.styleFrom(
                    side: const BorderSide(color: Colors.green, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Riwayat",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Column(
          spacing: 12,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(width: 1.5, color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Klinik Wahidiyah",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "owfejwfij eiwjfoiwje",
                        style: TextStyle(color: Colors.black54, fontSize: 10),
                      ),
                    ],
                  ),

                  Icon(
                    Icons.savings_rounded,
                    size: 22,
                    color: Colors.grey[500],
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(width: 1.5, color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Klinik Wahidiyah",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "owfejwfij eiwjfoiwje",
                        style: TextStyle(color: Colors.black54, fontSize: 10),
                      ),
                    ],
                  ),

                  Icon(Icons.savings_rounded, size: 22, color: Colors.green),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildSetLocation() {
  return Center(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.blueGrey[50],
              border: Border(
                bottom: BorderSide(
                  color: Colors.black12,
                  width: 1,
                  style: BorderStyle.solid,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Icon(Icons.location_pin, color: Colors.black87, size: 30),

                      Text(
                        "Lokasimu saat ini",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  Icon(Icons.search),
                ],
              ),
            ),
          ),

          Container(
            width: double.infinity,
            height: 60,
            color: Colors.blueGrey[50],
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Cari lokasi tujuan",
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Colors.black38,
                  ),
                  border: InputBorder.none,
                  prefixIcon: Icon(
                    Icons.location_pin,
                    color: Colors.green,
                    size: 30,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {},
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     spacing: 12,
//                     children: [
//                       Icon(Icons.location_pin, color: Colors.green, size: 30),

//                       Text(
//                         "Cari Lokasi Tujuan",
//                         style: TextStyle(
//                           color: Colors.grey[500],
//                           fontWeight: FontWeight.w500,
//                           fontSize: 15,
//                         ),
//                       ),
//                     ],
//                   ),

//                   Icon(Icons.search, size: 20),
//                 ],
//               ),
