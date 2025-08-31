import 'package:flutter/material.dart';

Widget azkarCard(String title, bool icon) {
  return Container(
    width: double.infinity,
    decoration: ShapeDecoration(
      color: const Color(0xff73537A),
      shape: RoundedRectangleBorder(
        side: const BorderSide(width: 1, color: Color(0xFFCAC4D0)),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(21.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          icon == true
              ? const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                )
              : Container(),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w900,
              letterSpacing: 0.15,
            ),
          ),
        ],
      ),
    ),
  );
}
