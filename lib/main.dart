import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';

// import 'package:flutter_application_1/screens/agent_buroq/profile_agent_buroq/upload_data_validation.dart';

// import 'screens/auth/welcome.dart';
// import 'screens/auth/login.dart';
// import 'screens/auth/login_number_phone.dart';
// import 'screens/auth/otp_code.dart';
// import 'screens/auth/register.dart';

// import 'screens/home/home.dart';
// import 'screens/home/notifications.dart';
// import 'screens/home/search.dart';
// import 'screens/home/location.dart';
import 'screens/home/maps/maps_location_purpose.dart';

// import 'screens/contact_&_payment/detail_restaurant.dart';
// import 'screens/contact_&_payment/information_shop.dart';
// import 'screens/contact_&_payment/checkout_product.dart';
// import 'screens/contact_&_payment/detail_order.dart';
// import 'screens/contact_&_payment/chat.dart';
// import 'screens/contact_&_payment/call.dart';
// import 'screens/agent_buroq/profile_agent_buroq/profile_settings.dart';
// import 'screens/agent_buroq/profile_agent_buroq/personal_information.dart';
// import 'screens/agent_buroq/profile_agent_buroq/driver_profile.dart';
// import 'screens/agent_buroq/profile_agent_buroq/driver_validation.dart';

// import 'screens/agent_buroq/home_agent_buroq/summary_trip.dart';
// import 'screens/agent_buroq/home_agent_buroq/home_agent_buroq.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "MyApp Flutter",
      initialRoute: "/",
      routes: {"/": (context) => MapsLocationPurpose()},
    );
  }
}
