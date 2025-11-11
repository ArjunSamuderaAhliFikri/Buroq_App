import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/home/location.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

class MapsLocationPurpose extends StatefulWidget {
  @override
  _MapsLocationPurpose createState() => _MapsLocationPurpose();
}

class _MapsLocationPurpose extends State<MapsLocationPurpose> {
  bool showBottomNavigationBar = false;

  void handleShowNavigation() {
    setState(() {
      showBottomNavigationBar = !showBottomNavigationBar;
    });
  }

  GoogleMapController? mapController;
  Set<Marker> markers = {};

  Set<Polyline> polylines = {
    Polyline(
      polylineId: PolylineId("route-1"),
      points: [
        LatLng(37.7749, -122.4194),
        LatLng(37.8051, -122.4300),
        LatLng(37.8070, -122.4093),
      ],
      color: Colors.blue,
      width: 4,
    ),
  };

  Set<Polygon> polygons = {
    Polygon(
      polygonId: PolygonId('area1'),
      points: [
        LatLng(37.7749, -122.4194),
        LatLng(37.8051, -122.4300),
        LatLng(37.8070, -122.4093),
      ],
      fillColor: Colors.green.withOpacity(0.3),
      strokeColor: Colors.green,
      strokeWidth: 2,
    ),
  };

  Future<void> _performGeocoding() async {
    List<geocoding.Location> locations = await geocoding.locationFromAddress(
      "1600 Amphitheatre Parkway, Mountain View, CA",
    );

    if (locations.isNotEmpty) {
      print(
        'Latitude: ${locations.first.latitude}, Longitude: ${locations.first.longitude}',
      );
    }
  }

  Future<void> _performReverseGeocoding() async {
    List<geocoding.Placemark> placemarks = await geocoding
        .placemarkFromCoordinates(33.7749, -122.4194);

    if (placemarks.isNotEmpty) {
      print(
        'Address: ${placemarks.first.street}, ${placemarks.first.locality}, ${placemarks.first.country}',
      );
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    setState(() {
      markers.add(
        Marker(
          markerId: MarkerId("marker-1"),
          position: LatLng(37.7749, -122.4194),
          infoWindow: InfoWindow(title: "Anda"),
        ),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: SizedBox(
          width: 40,
          height: 40,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.asset(
              "assets/images/default-profile.jpg",
              fit: BoxFit.cover,
            ),
          ),
        ),

        actions: [
          Container(
            height: 38,
            margin: EdgeInsets.only(right: 14),
            child: TextButton.icon(
              onPressed: () {},
              style: TextButton.styleFrom(backgroundColor: Colors.green),
              label: Text(
                "Stand By",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              icon: Icon(
                Icons.power_settings_new,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: LatLng(37.7749, -122.4194),
          zoom: 11,
        ),
        markers: markers,
        onTap: (LatLng latLng) {
          setState(() {
            markers = markers
                .map(
                  (marker) =>
                      marker.copyWith(infoWindowParam: InfoWindow.noText),
                )
                .toSet();
          });
        },

        zoomGesturesEnabled: true,
        tiltGesturesEnabled: true,
        rotateGesturesEnabled: true,
        scrollGesturesEnabled: true,

        mapType: MapType.normal,
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        compassEnabled: true,
      ),

      bottomNavigationBar: _sendCostumer(false, context),

      // bottomNavigationBar: _onTheWayOrder(
      //   showBottomNavigationBar,
      //   handleShowNavigation,
      // ),
      // bottomNavigationBar: _choiceLocation(context),

      // bottomNavigationBar: _searchLocation(
      //   showBottomNavigationBar,
      //   handleShowNavigation,
      // ),
    );
  }
}

// ANTAR CUSTOMER BOTTOM NAVIGATION BAR
Widget _sendCostumer(bool isDone, context) {
  void warningOrder() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        var screenSize = MediaQuery.of(context).size;
        return Dialog(
          child: Container(
            width: screenSize.width * 0.8,
            height: screenSize.height * 0.5 - 25,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "PERINGATAN!",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "Anda belum sampai pada titik jemput!",
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Pilih alasan dibawah ini :",
                  style: TextStyle(color: Colors.black54, fontSize: 14),
                  textAlign: TextAlign.center,
                ),

                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildOption("Permintaan dari pelanggan"),
                      _buildOption("Titik antar terhalang"),
                      _buildOption("GPS tidak valid"),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  child: Column(
                    spacing: 12,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 38,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          child: Text(
                            "Lanjutkan",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 38,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.green, width: 2),
                          ),
                          child: Text(
                            "Kembali",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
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
        );
      },
    );
  }

  return Container(
    width: double.infinity,
    height: 325,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 5,
          blurRadius: 7,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        _orderByBox(),
        const SizedBox(height: 8),
        _pickupInfoBox("Titik Jemput", "5 Menit | 0,5 Km"),
        const SizedBox(height: 20),
        SizedBox(
          height: 48,
          child: TextButton(
            onPressed: warningOrder,
            style: TextButton.styleFrom(backgroundColor: Colors.green),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 16,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "> > > >",
                      style: TextStyle(
                        color: Colors.black38,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),

                Text(
                  isDone ? "Orderan Selesai" : "Antar Costumer",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _buildOption(String infoOption) {
  return SizedBox(
    width: double.infinity,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 3,
      children: [
        Checkbox(
          onChanged: (bool? status) {},
          value: false,
          activeColor: Colors.green,
          checkColor: Colors.white,
          fillColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.selected)) {
              return Colors.green; // Fill color when selected
            }
            return Colors.grey; // Fill color when unselected
          }),
          overlayColor: MaterialStateProperty.all(
            Colors.green.withOpacity(0.2),
          ),
          splashRadius: 20,
        ),
        Text(infoOption, style: TextStyle(color: Colors.black87, fontSize: 14)),
      ],
    ),
  );
}

// TODO
// Pickup point - Titik Jemput

Widget _pickupPoint() {
  return Container(
    width: double.infinity,
    height: 425,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 5,
          blurRadius: 7,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        _infoOrderDriver(),
        const SizedBox(height: 8),

        _tarifBox(),
        const SizedBox(height: 3),
      ],
    ),
  );
}

Widget _tarifBox() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 238, 246, 250),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Tarif (Cash)",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          "Rp16.000",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

Widget _infoOrderDriver() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      _orderByBox(),
      const SizedBox(height: 8),
      _pickupInfoBox(
        "Titik Jemput",
        "Jalan Dhoho No. 717 Mojoroto, Kota Kediri, Jawa Timur, Indonesia dan ketika pasti terjadi",
      ),
      _pickupInfoBox(
        "Titik Antar",
        "Jalan Dhoho No. 717 Mojoroto, Kota Kediri, Jawa Timur, Indonesia dan ketika pasti terjadi",
      ),
    ],
  );
}

Widget _orderByBox() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: Colors.blueGrey[50],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            _circleAvatar("AA"),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Dipesan oleh",
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
                Text(
                  "Ahmad Ahmaji",
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.message_outlined,
                size: 18,
                color: Colors.black87,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.call_outlined,
                size: 18,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _pickupInfoBox(String isPoint, String pointInformation) {
  return Container(
    margin: EdgeInsets.only(top: 12),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: Colors.blueGrey[50],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isPoint == "Titik Jemput"
            ? Icon(Icons.location_on, size: 24, color: Colors.black38)
            : Icon(Icons.location_on, size: 24, color: Colors.red),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isPoint,
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
              Text(
                "STASIUN DHOHO",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                pointInformation,
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _circleAvatar(String initials) {
  return Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(
      color: Colors.blueGrey[100],
      borderRadius: BorderRadius.circular(50),
    ),
    child: Center(
      child: Text(
        initials,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
  );
}

Widget _pickupPointBottomNav() {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.05), // Shadow color with opacity
          spreadRadius: 5, // Extends the shadow
          blurRadius: 7, // Blurs the shadow
          offset: Offset(0, 3), // Shifts the shadow down by 3 pixels
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 12,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.cancel_presentation_rounded,
            size: 32,
            color: Colors.red,
          ),
        ),
        Expanded(
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text(
                    "Terima",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                      child: Center(
                        child: Text(
                          "8",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _isPickupPoint() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 238, 246, 250),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 6,
            children: [
              Icon(Icons.location_on, size: 20, color: Colors.red),
              _roundedIcon("Green Rounded"),
              _roundedIcon("Green Rounded"),
              _roundedIcon("Green Rounded"),
              _roundedIcon("End Point"),
              _roundedIcon("Grey Rounded"),
              _roundedIcon("Grey Rounded"),
              _roundedIcon("Grey Rounded"),
              _roundedIcon("Grey Rounded"),
              _roundedIcon("Grey Rounded"),
              _roundedIcon("End Point"),
            ],
          ),
        ),

        SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              const Text(
                "Titik Jemput",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),

              Text(
                "JALAN RAYA MOJOROTO",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),

              Text(
                "Jalan Dhoho No. 717 Mojoroto, Kediri Jawa Timur",
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),

              const SizedBox(height: 6),

              const Text(
                "Titik Antar",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),

              Text(
                "STASIUN DHOHO",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),

              Text(
                "Jalan Dhoho No. 717 Mojoroto, Kediri Jawa Timur",
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),

              const SizedBox(height: 3),

              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 2.5, horizontal: 16),
                  backgroundColor: Colors.green,
                ),
                child: Text(
                  "Jarak : 5,40 km",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _roundedIcon(String isEndPoint) {
  return Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(
      color: isEndPoint == "End Point"
          ? Colors.white
          : isEndPoint == "Grey Rounded"
          ? Colors.grey
          : Colors.green,
      borderRadius: BorderRadius.circular(50),
      border: Border.all(
        width: isEndPoint == "End Point" ? 2 : 0,
        color: Colors.green,
      ),
    ),
  );
}

Widget _onTheWayOrder(showBottomNavigationBar, handleShowNavigation) {
  return Container(
    width: double.infinity,
    height: 350,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5), // Shadow color and opacity
          spreadRadius: 5, // How far the shadow spreads
          blurRadius: 7, // How blurry the shadow is
          offset: Offset(0, 3), // Horizontal and vertical offset of the shadow
        ),
      ],
    ),
    child: ListView(
      scrollDirection: Axis.vertical,
      children: [
        // InkWell(
        //   onTap: handleShowNavigation,
        //   child: Container(
        //     width: 150,
        //     height: 6,
        //     decoration: BoxDecoration(
        //       color: Colors.black54,
        //       borderRadius: BorderRadius.circular(50),
        //     ),
        //     margin: EdgeInsets.only(bottom: 12),
        //   ),
        // ),
        // SizedBox(height: showBottomNavigationBar ? 0 : 50),
        const Text(
          "Drivermu sedang dalam perjalanan",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
            height: 2,
          ),
        ),
        Text(
          "Datang sesaat lagi 2:20",
          style: TextStyle(color: Colors.black54, fontSize: 14.5),
        ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 6,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[50],
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: Text(
                          "AA",
                          style: TextStyle(color: Colors.black87, fontSize: 15),
                        ),
                      ),
                    ),

                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 2,
                        children: [
                          Text(
                            "Ahmad Andi",
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                            ),
                          ),

                          RichText(
                            text: TextSpan(
                              children: [
                                WidgetSpan(
                                  child: Icon(
                                    Icons.star,
                                    color: Colors.yellow,
                                    size: 20,
                                  ),
                                ),
                                TextSpan(
                                  text: "4.9 (651 reviews)",
                                  style: TextStyle(
                                    color: Colors.black38,
                                    fontSize: 11,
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

              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 1,
                  children: [
                    Text(
                      "Vario",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                    Text(
                      "9FIE9FE999I9",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(
          child: Column(
            spacing: 6,
            children: <Widget>[
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Subtotal",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      "Rp100.000,00",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Voucher",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      "-Rp5.000,00",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Total Pembayaran",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      "Rp95.000,00",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                "Payment Method",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Row(
                spacing: 10,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 1),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black54, width: 1.5),
                    ),
                    child: Center(child: Text("Rp")),
                  ),

                  Text(
                    "Cash",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        SizedBox(
          child: Column(
            spacing: 6,
            children: <Widget>[
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Penumpang",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      "Arjun Samudera Ahli Fikri",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Alamat",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Container(
                      width: 220,
                      // color: Colors.red,
                      child: Text(
                        "Jln KH. Wahid Hasyim Asyari GG Gondak Bandar Lor GG 5A No.29",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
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
  );
}

Widget _detailOrder() {
  return Container(
    width: double.infinity,
    height: 375,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5), // Shadow color and opacity
          spreadRadius: 5, // How far the shadow spreads
          blurRadius: 7, // How blurry the shadow is
          offset: Offset(0, 3), // Horizontal and vertical offset of the shadow
        ),
      ],
    ),
    child: ListView(
      scrollDirection: Axis.vertical,
      children: [
        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Profile information
              SizedBox(
                child: Row(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person_2_rounded,
                      size: 36,
                      color: Colors.black87,
                    ),

                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 1,
                        children: [
                          Text(
                            "Jhon Doe",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          Text(
                            "Will deliver your order",
                            style: TextStyle(
                              color: Colors.black38,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                child: Row(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.message_outlined,
                        size: 24,
                        color: Colors.black87,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.call_outlined,
                        size: 24,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              const Text(
                "Estimasi Waktu",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              Text(
                "10:00 - 10:20",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        _buildStatusOrder(),

        const SizedBox(height: 18),

        SizedBox(
          child: Column(
            spacing: 6,
            children: <Widget>[
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Rincian Pesanan",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      "Susu Karmila - Sucok ( Susu Coklat )",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Alamat",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Container(
                      width: 220,
                      // color: Colors.red,
                      child: Text(
                        "Jln KH. Wahid Hasyim Asyari GG Gondak Bandar Lor GG 5A No.29",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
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
  );
}

Widget _buildStatusOrder() {
  final List<IconData> statusIcons = [
    Icons.receipt_long, // Pesanan dibuat
    Icons.kitchen, // Diproses / Dimasak
    Icons.delivery_dining, // Dikirim
    Icons.check_circle, // Selesai
  ];
  return Container(
    padding: EdgeInsets.only(top: 10, bottom: 20),
    decoration: BoxDecoration(
      border: Border(
        top: BorderSide(width: 4, color: Colors.grey.shade300),
        bottom: BorderSide(width: 4, color: Colors.grey.shade300),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Status Pesanan",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),

        const SizedBox(height: 8),

        // Status Order
        Text(
          "Mempersiapkan",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 6,
            children: [
              Icon(statusIcons[0], size: 28, color: Colors.black87),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              Icon(statusIcons[1], size: 28, color: Colors.black54),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              Icon(statusIcons[2], size: 28, color: Colors.black54),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              _roundedProccess(),
              Icon(statusIcons[3], size: 28, color: Colors.black54),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _roundedProccess() {
  return Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(50),
      color: Colors.grey.shade300,
    ),
  );
}

Widget _choiceLocation(context) {
  return Container(
    width: double.infinity,
    height: 225,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5), // Shadow color and opacity
          spreadRadius: 5, // How far the shadow spreads
          blurRadius: 7, // How blurry the shadow is
          offset: Offset(0, 3), // Horizontal and vertical offset of the shadow
        ),
      ],
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tentukan titik jemput",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),

        const Text(
          "Pilih lokasi untuk titik jemputmu",
          style: TextStyle(color: Colors.black54, fontSize: 12),
        ),

        const SizedBox(height: 32),

        SizedBox(
          width: double.infinity,
          height: 36,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(backgroundColor: Colors.green),
            child: const Text(
              "Edit Alamat",
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        InkWell(
          onTap: () {},
          child: Container(
            height: 52,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border.all(width: 1.5, color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(50),
              color: Colors.green.shade100,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Klinik Wahidiyah",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      "owfejwfij eiwjfoiwje",
                      style: TextStyle(color: Colors.black54, fontSize: 10),
                    ),
                  ],
                ),

                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          width: double.infinity,
                          height: 225,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              const Text(
                                "Catatan untuk driver",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                margin: EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.green.shade100,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  spacing: 16,
                                  children: [
                                    const Icon(
                                      Icons.location_on,
                                      size: 28,
                                      color: Colors.black87,
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(
                                height: 48,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText:
                                          "Saya pakai baju hijau, celana hitam, dll...",
                                      hintStyle: TextStyle(
                                        color: Colors.black38,
                                        fontSize: 14,
                                      ),
                                      enabledBorder: InputBorder.none,
                                      suffixIcon: Icon(
                                        Icons.note_outlined,
                                        size: 24,
                                        color: Colors.black38,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 12,
                                      ),
                                      filled: true,
                                      fillColor: Colors.blueGrey[100],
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
                  icon: Icon(Icons.edit, size: 20, color: Colors.green),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _searchLocation(showBottomNavigationBar, handleShowNavigation) {
  return Container(
    width: double.infinity,
    height: showBottomNavigationBar ? 365 : 70,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5), // Shadow color and opacity
          spreadRadius: 5, // How far the shadow spreads
          blurRadius: 7, // How blurry the shadow is
          offset: Offset(0, 3), // Horizontal and vertical offset of the shadow
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 4,
      children: [
        InkWell(
          onTap: handleShowNavigation,
          child: Container(
            width: 150,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(50),
            ),
            margin: EdgeInsets.only(bottom: 12),
          ),
        ),

        SizedBox(height: showBottomNavigationBar ? 0 : 50),

        SizedBox(
          height: 44,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari lokasi tujuan",
                hintStyle: TextStyle(color: Colors.black54, fontSize: 14),
                enabledBorder: InputBorder.none,
                prefixIcon: Icon(
                  Icons.location_on,
                  color: Colors.green,
                  size: 20,
                ),
                suffixIcon: Icon(Icons.search, size: 20, color: Colors.black54),
                filled: true, // Crucial: Enables background filling
                fillColor: Colors.blueGrey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 6),

        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(
                  side: BorderSide(color: Colors.green, width: 1.5),
                ),
                label: Text(
                  "Rumah",
                  style: TextStyle(color: Colors.black87, fontSize: 12),
                ),
                icon: Icon(Icons.home, size: 20, color: Colors.green),
              ),

              const SizedBox(width: 12),
              TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(
                  side: BorderSide(color: Colors.green, width: 1.5),
                ),
                label: Text(
                  "Kantor",
                  style: TextStyle(color: Colors.black87, fontSize: 12),
                ),
                icon: Icon(Icons.pin, size: 20, color: Colors.green),
              ),

              const SizedBox(width: 12),
              TextButton.icon(
                onPressed: () {},
                style: TextButton.styleFrom(
                  side: BorderSide(color: Colors.green, width: 1.5),
                ),
                label: Text(
                  "Penginapan",
                  style: TextStyle(color: Colors.black87, fontSize: 12),
                ),
                icon: Icon(Icons.pin, size: 20, color: Colors.green),
              ),

              const SizedBox(width: 12),
            ],
          ),
        ),

        const SizedBox(height: 6),

        SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              const Text(
                "Riwayat",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.left,
              ),

              SizedBox(
                height: 140,
                child: ListView(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: Colors.grey.shade300,
                          ),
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
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),

                            Icon(
                              Icons.savings_rounded,
                              size: 22,
                              color: Colors.green,
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: Colors.grey.shade300,
                          ),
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
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),

                            Icon(
                              Icons.savings_rounded,
                              size: 22,
                              color: Colors.green,
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: Colors.grey.shade300,
                          ),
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
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),

                            Icon(
                              Icons.savings_rounded,
                              size: 22,
                              color: Colors.green,
                            ),
                          ],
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
  );
}
