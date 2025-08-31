//t2 Core Packages Imports
import 'package:flutter/material.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class LoadingScreen extends StatelessWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const LoadingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "الأعدادات",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 22,
              fontFamily: "Roboto",
            ),
          ),
        ),
      ),
      body: SizedBox(
        width: w,
        height: h,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
    //!SECTION
  }
}
