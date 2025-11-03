// import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/rendering.dart';

// class HomeStateful extends StatefulWidget {
//   const HomeStateful({super.key});

//   @override
//   State<HomeStateful> createState() => Home();
// }

// class Home extends State<HomeStateful> {
//   int _current = 0;
//   final CarouselSliderController _controller = CarouselSliderController();

//   @override
//   Widget build(BuildContext context) {
//     final List<String> mediaCarousell = [
//       "assets/images/example-carousel.jpg",
//       "assets/images/example-carousel-1.jpg",
//       "assets/images/example-carousel-2.jpg",
//       "assets/images/example-carousel-3.jpg",
//     ];

//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
//           child: ListView(
//             scrollDirection: Axis.vertical,
//             children: [
//               // App Bar
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // Wrapper Children
//                   Row(
//                     spacing: 16,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       // Circle Profile
//                       Container(
//                         width: 44,
//                         height: 44,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(150),
//                           color: Colors.grey[200],
//                         ),
//                         child: Center(
//                           child: Text(
//                             "AA",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black54,
//                             ),
//                           ),
//                         ),
//                       ),

//                       // Address
//                       Column(
//                         spacing: 1,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Rumah",
//                             textAlign: TextAlign.start,
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black87,
//                             ),
//                           ),
//                           Text(
//                             "JL.KH Wahid Hasyim",
//                             style: TextStyle(color: Colors.grey, fontSize: 12),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     spacing: 10,
//                     children: [
//                       Container(
//                         width: 38,
//                         height: 38,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(150),
//                           color: Colors.grey[300],
//                         ),
//                         child: Center(
//                           child: IconButton(
//                             onPressed: () {},
//                             icon: Icon(Icons.notifications_outlined),
//                             iconSize: 18,
//                             color: Colors.black87,
//                             tooltip: "Notifications",
//                           ),
//                         ),
//                       ),

//                       Container(
//                         width: 38,
//                         height: 38,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(150),
//                           color: Colors.grey[300],
//                         ),
//                         child: Center(
//                           child: IconButton(
//                             onPressed: () {},
//                             icon: Icon(Icons.shopping_cart_outlined),
//                             iconSize: 18,
//                             color: Colors.black87,
//                             tooltip: "Notifications",
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),

//               // Input Area
//               Container(
//                 width: double.infinity,
//                 height: 38,
//                 margin: EdgeInsets.only(top: 28, bottom: 10),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     labelText: "Cari..",
//                     labelStyle: TextStyle(color: Colors.black54, fontSize: 14),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(color: Colors.black26, width: 1),
//                       borderRadius: BorderRadius.circular(150),
//                     ),
//                     prefixIcon: Icon(Icons.search_outlined, size: 18),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 12),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 spacing: 5,
//                 children: [
//                   Container(
//                     width: 85,
//                     height: 85,
//                     decoration: BoxDecoration(
//                       border: Border.all(width: 2, color: Colors.green),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: TextButton(
//                       onPressed: () {},
//                       child: Center(
//                         child: Text(
//                           "Buroq\n Food",
//                           style: TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Container(
//                     width: 85,
//                     height: 85,
//                     decoration: BoxDecoration(
//                       border: Border.all(width: 2, color: Colors.green),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: TextButton(
//                       onPressed: () {},
//                       child: Center(
//                         child: Text(
//                           "Buroq\n Ride",
//                           style: TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Container(
//                     width: 85,
//                     height: 85,
//                     decoration: BoxDecoration(
//                       border: Border.all(width: 2, color: Colors.green),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: TextButton(
//                       onPressed: () {},
//                       child: Center(
//                         child: Text(
//                           "Buroq\n  Pay",
//                           style: TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {
//                       print("Hello!");
//                     },
//                     child: Container(
//                       width: 85,
//                       height: 85,
//                       decoration: BoxDecoration(
//                         border: Border.all(width: 2, color: Colors.green),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Icon(
//                         Icons.qr_code_2,
//                         size: 70,
//                         color: Colors.green,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 36),

//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 spacing: 20,
//                 children: [
//                   Text(
//                     "Penawaran Untukmu",
//                     style: TextStyle(
//                       color: Colors.grey[900],
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Icon(Icons.arrow_right_rounded),
//                 ],
//               ),

//               SizedBox(height: 16),

//               Container(
//                 width: double.infinity,
//                 height: 170,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[400],
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),

//               // CarouselSlider(
//               //   options: CarouselOptions(
//               //     height: 170,
//               //     viewportFraction: 1.0,
//               //     enlargeCenterPage: true,
//               //     autoPlay: true,
//               //     onPageChanged: (index, reason) {
//               //       setState(() {
//               //         _current = index;
//               //       });
//               //     },
//               //   ),
//               //   items: mediaCarousell
//               //       .map(
//               //         (media) => Container(
//               //           padding: EdgeInsets.symmetric(horizontal: 4),
//               //           child: ClipRRect(
//               //             borderRadius: BorderRadius.circular(15.0),
//               //             child: Image.asset(
//               //               media,
//               //               fit: BoxFit.fill,
//               //               width: 1000,
//               //             ),
//               //           ),
//               //         ),
//               //       )
//               //       .toList(),
//               // ),
//               SizedBox(height: 14),

//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.center,
//               //   children: mediaCarousell.asMap().entries.map((entry) {
//               //     return GestureDetector(
//               //       onTap: () {
//               //         // You may want to update _current and animate the carousel here
//               //         // Example: _controller.animateToPage(entry.key);
//               //       },
//               //       child: Container(
//               //         width: 20,
//               //         height: 6,
//               //         margin: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
//               //         decoration: BoxDecoration(
//               //           shape: BoxShape.circle,
//               //           color:
//               //               (Theme.of(context).brightness == Brightness.dark
//               //                       ? Colors.white
//               //                       : Colors.black)
//               //                   .withOpacity(_current == entry.key ? 0.9 : 0.4),
//               //         ),
//               //       ),
//               //     );
//               //   }).toList(),
//               // ),

//               // https://blog.logrocket.com/creating-image-carousel-flutter/
//               SizedBox(height: 14),
//               Text(
//                 "Pesan Lagi",
//                 style: TextStyle(
//                   color: Colors.grey[900],
//                   fontWeight: FontWeight.bold,
//                   fontSize: 18,
//                 ),
//               ),

//               Container(
//                 margin: EdgeInsets.only(top: 16),
//                 height: 200,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Column(
//                       children: [
//                         Flexible(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(20),
//                                 child: Image.asset(
//                                   'assets/images/food-item.jpg',
//                                   width: 180,
//                                   height: 180,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               const SizedBox(height: 8), // beri jarak
//                               Text(
//                                 "Ayam Geprek",
//                                 style: TextStyle(
//                                   color: Colors.black87,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
