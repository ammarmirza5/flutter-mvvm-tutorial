import 'package:flutter/material.dart';
import 'package:flutter_getx/res/colors/app_colors.dart';

class InternetExceptionWidget extends StatefulWidget {
  final VoidCallback onPressed;
  const InternetExceptionWidget({super.key, required this.onPressed});

  @override
  State<InternetExceptionWidget> createState() =>
      _InternetExceptionWidgetState();
}

class _InternetExceptionWidgetState extends State<InternetExceptionWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Icon(Icons.wifi_off, color: Colors.red),
          SizedBox(height: 20),
          Text(
            'No Internet Connection',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Please check your internet settings and try again.',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: widget.onPressed, child: Text('Retry')),
        ],
      ),
    );
  }
}
