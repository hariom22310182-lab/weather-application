import 'package:flutter/material.dart';

class Hourlyforcast extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const Hourlyforcast({
    super.key,
    required this.time,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Card(
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                time,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                maxLines: 1,overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10),
              Icon(icon, size: 37),
              SizedBox(height: 10),
              Text(
                temp,
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
