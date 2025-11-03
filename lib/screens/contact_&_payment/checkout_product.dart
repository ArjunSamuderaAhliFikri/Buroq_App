import 'package:flutter/material.dart';

class CheckoutProduct extends StatelessWidget {
  const CheckoutProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              _buildHeroImage(),

              const SizedBox(height: 24),

              _buildDescriptionProduct(),

              const SizedBox(height: 10),

              // TODOOOOO
              _buildOptions("Pilihan Level", "Harus Dipilih"),
              _buildOptions("Toping", "Pilih Sesukamu"),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            color: Colors.blueGrey[100],
          ),
          child: ElevatedButton(
            onPressed: () {},
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.green),
            ),
            child: Text(
              "Tambahkan Rp15.000",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// TODOOO
Widget _buildOptions(String title, String description) {
  return SizedBox(
    width: double.infinity,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, // biar lebih rapi
      children: <Widget>[
        Text(
          title,
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: const Text(
                  "Level Pedas",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                  ),
                ),
                value: "pedas",
                groupValue: "Pedas Banget!",
                onChanged: (value) {},
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const Text(
              "Gratis",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w400,
                fontSize: 15,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),
      ],
    ),
  );
}

Widget _buildDescriptionProduct() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(width: 1.5, color: Colors.grey.shade300),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Lorem Ipsum",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              "Rp12.000",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Container(
          width: double.infinity,
          child: Text(
            "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
            style: TextStyle(
              color: Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildHeroImage() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(14),
    child: Image.asset(
      width: double.infinity,
      height: 120,
      "assets/images/food-item.jpg",
      fit: BoxFit.cover,
    ),
  );
}
