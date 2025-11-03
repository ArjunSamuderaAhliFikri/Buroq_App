import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeStateful extends StatefulWidget {
  const HomeStateful({super.key});

  @override
  State<HomeStateful> createState() => _HomeState();
}

class _HomeState extends State<HomeStateful> {
  int _current = 0;
  int _currentNavigationBar = 0;

  void _switchNavigation(int index) {
    setState(() {
      _currentNavigationBar = index;
    });
  }

  final CarouselSliderController _controller = CarouselSliderController();

  final List<String> mediaCarousell = [
    "assets/images/example-carousel.jpg",
    "assets/images/example-carousel-1.jpg",
    "assets/images/example-carousel-2.jpg",
    "assets/images/example-carousel-3.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ListView(
            children: [
              _buildAppBar(),
              const SizedBox(height: 28),
              _buildSearchInput(),
              const SizedBox(height: 20),
              _buildMainMenu(),
              const SizedBox(height: 36),
              _buildOffersSection("Penawaran Untukmu"),
              const SizedBox(height: 14),
              _buildOrderAgainSection("Pesan Lagi"),
              const SizedBox(height: 0),
              _buildOrderAgainSection("Cobain Makanan Baru"),
              const SizedBox(height: 0),
              _buildOffersSection("Penawaran Untukmu"),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        elevation: 0,
        height: 80,
        selectedIndex: _currentNavigationBar,
        onDestinationSelected: _switchNavigation,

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

  // ===========================
  // 🧩 Sub-Widgets
  // ===========================

  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: 16,
          children: [
            // Profile Circle
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(150),
                color: Colors.grey[200],
              ),
              child: const Center(
                child: Text(
                  "AA",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
            // Address
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Rumah",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  "JL.KH Wahid Hasyim",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        Row(
          spacing: 10,
          children: [
            _buildCircleIcon(Icons.notifications_outlined),
            _buildCircleIcon(Icons.shopping_cart_outlined),
          ],
        ),
      ],
    );
  }

  Widget _buildCircleIcon(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(150),
        color: Colors.grey[300],
      ),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon),
        iconSize: 18,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSearchInput() {
    return Container(
      height: 40,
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
    );
  }

  Widget _buildMainMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildMenuButton("Buroq\n Food"),
        _buildMenuButton("Buroq\n Ride"),
        _buildMenuButton("Buroq\n  Pay"),
        InkWell(
          onTap: () => debugPrint("QR Clicked!"),
          child: Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: Colors.green),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.qr_code_2, size: 70, color: Colors.green),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuButton(String label) {
    return Container(
      width: 85,
      height: 85,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.green),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextButton(
        onPressed: () {},
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOffersSection(String titleHeroImage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 20,
          children: [
            Text(
              titleHeroImage,
              style: TextStyle(
                color: Colors.grey[900],
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Icon(Icons.arrow_right_rounded),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          height: 170,
          decoration: BoxDecoration(
            color: Colors.grey[400],
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ],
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
