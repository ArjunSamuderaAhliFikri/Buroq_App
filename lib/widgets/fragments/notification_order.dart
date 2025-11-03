import 'package:flutter/material.dart';

class NotificationOrder extends StatelessWidget {
  const NotificationOrder({super.key, required this.statusNotification});
  final bool statusNotification;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      margin: EdgeInsets.only(top: 16),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            offset: Offset(0.5, 1.8),
            blurRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          _headerNotification(statusNotification),
          _descriptionNotification(),
        ],
      ),
    );
  }
}

Widget _descriptionNotification() {
  return Container(
    margin: EdgeInsets.only(top: 16),
    child: Text(
      "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's lorem ipsum sit lorem sit amert dlor",
      style: TextStyle(fontSize: 14, color: Colors.black87),
    ),
  );
}

Widget _headerNotification(bool statusNotification) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 14,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: statusNotification ? Colors.green : Colors.red,
            ),
            child: Center(
              child: statusNotification
                  ? Icon(
                      Icons.check_outlined,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    )
                  : Text(
                      "X",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),

          Container(
            child: Text(
              statusNotification ? "Pesanan Berhasil" : "Order Canceled!",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: statusNotification ? Colors.green : Colors.red,
        ),
      ),
    ],
  );
}
