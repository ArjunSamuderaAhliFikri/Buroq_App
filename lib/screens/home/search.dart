import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: _buildListFoods(context),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        elevation: 0,
        height: 80,
        selectedIndex: 1,

        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: "Beranda",
          ),
          NavigationDestination(
            icon: Icon(Icons.local_activity_outlined),
            label: "Aktivitas",
          ),
          NavigationDestination(icon: Icon(Icons.chat_outlined), label: "Chat"),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

Widget _buildListFoods(context) {
  return ListView(
    children: [
      const SizedBox(height: 8),

      Container(
        height: 38,
        child: TextField(
          decoration: InputDecoration(
            labelText: "Cari..",
            labelStyle: const TextStyle(color: Colors.black54, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.black26, width: 1),
              borderRadius: BorderRadius.circular(150),
            ),
            prefixIcon: const Icon(Icons.search_outlined, size: 18),
          ),
        ),
      ),

      const SizedBox(height: 16),

      SizedBox(
        height: 32, // beri tinggi agar horizontal ListView tampil sempurna
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            IconButton(
              icon: Icon(Icons.list_alt_outlined),
              iconSize: 20,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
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
                              Center(
                                child: Container(
                                  width: 40,
                                  height: 5,
                                  margin: const EdgeInsets.only(bottom: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Filter",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    const Text(
                                      "Urutkan",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 20),

                                    SizedBox(
                                      height:
                                          32, // beri tinggi agar horizontal ListView tampil sempurna
                                      child: ListView(
                                        scrollDirection: Axis.horizontal,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: Colors.blueGrey[100],
                                            ),
                                            margin: const EdgeInsets.only(
                                              right: 8,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                            ),
                                            child: Center(
                                              child: Text("Terdekat"),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: Colors.blueGrey[100],
                                            ),
                                            margin: const EdgeInsets.only(
                                              right: 8,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                            ),
                                            child: Center(
                                              child: Text("Terdekat"),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 32),

                                    Text(
                                      "Rentang Harga",
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Container(
                                      width: double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: Colors.black26,
                                                  width: 1,
                                                ),
                                              ),
                                            ),
                                            child: CheckboxListTile.adaptive(
                                              title: const Text(
                                                "Harga diatas Rp10.000,00",
                                                style: TextStyle(
                                                  color: Colors.black87,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              value: true,
                                              onChanged: (bool? value) {},
                                              activeColor: Colors.green,
                                              checkColor: Colors.green,
                                              controlAffinity:
                                                  ListTileControlAffinity
                                                      .leading,
                                              contentPadding: EdgeInsets.zero,
                                            ),
                                          ),

                                          const SizedBox(height: 32),
                                          const Text(
                                            "Diskon",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 12),

                                          SizedBox(
                                            width: double.infinity,
                                            child: Wrap(
                                              spacing: 16,
                                              runSpacing: 12,
                                              alignment: WrapAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          50,
                                                        ),
                                                    color: Colors.blueGrey[50],
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 8,
                                                      ),
                                                  child: const Text(
                                                    "Hamburger",
                                                  ),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          50,
                                                        ),
                                                    color: Colors.blueGrey[50],
                                                  ),
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 8,
                                                      ),
                                                  child: const Text(
                                                    "Hamburger",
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
                        );
                      },
                    );
                  },
                );
              },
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

      const SizedBox(height: 12),

      Text(
        "2 hasil pencarian",
        style: TextStyle(color: Colors.black87, fontSize: 18),
      ),

      const SizedBox(height: 24),

      Container(
        width: double.infinity,
        height: 120,
        margin: EdgeInsets.only(top: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 18,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  "assets/images/food-item.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Pecel Ponorogo | Kediri",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    "Nasi Pecel. Nasi Goreng...",
                    style: TextStyle(fontSize: 11, color: Colors.black54),
                  ),

                  const SizedBox(height: 4),

                  RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      children: [
                        const TextSpan(text: "1.5 km"),
                        const TextSpan(text: " | "),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Icon(
                            Icons.star,
                            size: 14,
                            color: Colors.yellow,
                          ),
                        ),
                        const TextSpan(text: "4.8 (1.2k)"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.green,
                        ),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 2,
                        ),

                        child: Text(
                          "Rp15.000,00",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.green,
                        ),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 2,
                        ),

                        child: Text(
                          "Rp15.000,00",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Peringatan, gerai tutup pada 19:00",
                    style: TextStyle(color: Colors.black87, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildNotFound() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Tidak Tersedia",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          "Maaf, sementara makanan yang anda cari belum \n tersedia.",
          style: TextStyle(color: Colors.black54, fontSize: 13),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

Widget _buildPageSearch() {
  return Column(
    children: [
      Container(
        height: 38,
        child: TextField(
          decoration: InputDecoration(
            labelText: "Cari..",
            labelStyle: const TextStyle(color: Colors.black54, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.black26, width: 1),
              borderRadius: BorderRadius.circular(150),
            ),
            prefixIcon: const Icon(Icons.search_outlined, size: 18),
          ),
        ),
      ),

      SizedBox(height: 40),

      Container(
        width: double.infinity,
        child: Text(
          "Pencarian Sebelumnya",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.black87,
          ),
          textAlign: TextAlign.left,
        ),
      ),

      const SizedBox(height: 16),

      SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: 16,
          runSpacing: 12,
          alignment: WrapAlignment.start,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.blueGrey[50],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: const Text("Hamburger"),
            ),
          ],
        ),
      ),

      const SizedBox(height: 36),

      Container(
        width: double.infinity,
        child: Text(
          "Rekomendasi Untukmu",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.black87,
          ),
          textAlign: TextAlign.left,
        ),
      ),

      const SizedBox(height: 16),

      SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: 16,
          runSpacing: 12,
          alignment: WrapAlignment.start,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.blueGrey[50],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: const Text("Hamburger"),
            ),
          ],
        ),
      ),
    ],
  );
}
