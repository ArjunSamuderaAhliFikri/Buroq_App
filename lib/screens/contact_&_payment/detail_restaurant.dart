import 'package:flutter/material.dart';

class DetailRestaurant extends StatelessWidget {
  const DetailRestaurant({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> _buildPopupBottom() {
      return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.7,
            minChildSize: 0.5,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        width: double.infinity,
                        height: 350,
                        "assets/images/food-item.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Nasi Pecel",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      "Rp12.000,00",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 30,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black87,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: TextButton.icon(
                              onPressed: () {},
                              label: Text(
                                "Simpan",
                                style: TextStyle(fontSize: 10),
                              ),
                              icon: Icon(Icons.favorite_outline, size: 14),
                            ),
                          ),

                          Container(
                            height: 30,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black87,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: TextButton.icon(
                              onPressed: () {},
                              label: Text(
                                "Bagikan",
                                style: TextStyle(fontSize: 10),
                              ),
                              icon: Icon(Icons.share, size: 14),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 52),

                    Container(
                      width: double.infinity,
                      height: 36,
                      child: TextButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            Colors.green,
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          "Tambahkan Pembelian",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    }

    void _orderIsSuccess() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            alignment: Alignment.center,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              width: 330,
              height: 180,
              child: Column(
                children: [
                  SizedBox(height: 12),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(150),
                      color: Colors.green,
                      boxShadow: [
                        BoxShadow(color: Colors.green, spreadRadius: 3),
                      ],
                    ),
                    child: Center(
                      child: Icon(Icons.check, size: 32, color: Colors.white),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 24),
                    child: Text(
                      "Pesanan Berhasil",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 2.5),
                    child: Text(
                      "Pesanan kamu segera disiapkan",
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    void _showSnackBar() {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Container(
            height: 30,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "1 Item",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),

                Text(
                  "Warung Karmila",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: StadiumBorder(),
          action: SnackBarAction(
            label: "Rp15.000",
            textColor: Colors.white,
            onPressed: () {},
          ),
          padding: EdgeInsets.only(left: 20),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            SizedBox(
              width: double.infinity,
              height: 190,
              child: Image.asset(
                "assets/images/example-carousel-1.jpg",
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 2),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            const SizedBox(height: 2),
                            Text(
                              "Warung Karmila Minalloh",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                            ),

                            Text(
                              "Jalan Raya Dhoho 717 ",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              "Buka",
                              style: TextStyle(
                                color: Colors.black38,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),

                        Container(
                          child: Column(
                            children: [
                              SizedBox(
                                child: IconButton(
                                  icon: Icon(Icons.favorite_border_outlined),
                                  onPressed: () {},
                                ),
                              ),
                              SizedBox(
                                child: IconButton(
                                  icon: Icon(Icons.info_outline_rounded),
                                  onPressed: () {},
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FittedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 4,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                  children: [
                                    const TextSpan(text: "1.5 km"),
                                    const TextSpan(text: " | "),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Icon(
                                        Icons.star_border_outlined,
                                        size: 14,
                                        color: Colors.yellow,
                                      ),
                                    ),
                                    const TextSpan(text: "4.8 (1.2k)"),
                                  ],
                                ),
                              ),

                              RichText(
                                text: TextSpan(
                                  text: "",
                                  style: TextStyle(height: 1.5),
                                  children: [
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Icon(
                                        Icons.shopping_basket_outlined,
                                        size: 18,
                                        color: Colors.black54,
                                      ),
                                    ),

                                    TextSpan(text: "   "),

                                    TextSpan(
                                      text: "99++ Pesanan",
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          "Ulasan",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.black87,
                            decorationStyle: TextDecorationStyle.solid,
                            decorationThickness: 2.0,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height:
                          30, // beri tinggi agar horizontal ListView tampil sempurna
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.black87,
                            ),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Center(
                              child: Text(
                                "Untukmu",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.blueGrey[100],
                            ),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Center(child: Text("Terdekat")),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    _buildOrderAgainSection("Spesial Untukmu"),

                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Susu",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      height: 130,
                      margin: EdgeInsets.only(top: 28),
                      padding: EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.black38, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              width: 120,
                              height: 120,
                              "assets/images/food-item.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),

                          Container(
                            width: 230,
                            margin: EdgeInsets.only(left: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Sucok",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                                ),

                                const SizedBox(height: 3),
                                Text(
                                  "Sucok Susu murni asik dengan campuran asli",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.black87,
                                  ),
                                ),

                                const SizedBox(height: 18),

                                SizedBox(
                                  width: double.infinity,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Rp12.000,00",
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                      SizedBox(
                                        height: 32,
                                        child: TextButton(
                                          onPressed: () {
                                            _orderIsSuccess();
                                          },
                                          style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                  Colors.green,
                                                ),
                                          ),
                                          child: Text(
                                            "Tambah",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderAgainSection(String titleSlider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titleSlider,
          style: TextStyle(
            color: Colors.grey[900],
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 300,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildFoodCard("assets/images/food-item.jpg", "Ayam Geprek"),
              const SizedBox(width: 12),
              _buildFoodCard("assets/images/food-item.jpg", "Nasi Goreng"),
              const SizedBox(width: 12),
              _buildFoodCard("assets/images/food-item.jpg", "Mie Ayam"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFoodCard(String imagePath, String title) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imagePath,
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          SizedBox(height: 2.5),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  children: [
                    const TextSpan(text: "1.5 km"),
                    const TextSpan(text: " | "),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.star_border_outlined,
                        size: 14,
                        color: Colors.green,
                      ),
                    ),
                    const TextSpan(text: "4.8 (1.2k)"),
                  ],
                ),
              ),

              Icon(
                Icons.favorite_border_outlined,
                size: 24,
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
