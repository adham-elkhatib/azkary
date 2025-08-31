import 'package:flutter/material.dart';

import '../Screens/azkar/zekr_details.screen.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class ZekrCard extends StatelessWidget {
  //SECTION - Widget Arguments
  final String zekrText;
  final String? zekrRepetition;
  final bool? showTextButton;
  final String videoPath;

  //!SECTION
  //
  const ZekrCard({
    Key? key,
    required this.zekrText,
    required this.zekrRepetition,
    this.showTextButton,
    required this.videoPath,
  }) : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets
    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: const ShapeDecoration(
            shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1,
            color: Color(0xffCAC4D0),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
        )),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          zekrText,
                          // azkarText[mainIndex][subIndex].value,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xff1D1A23),
                            letterSpacing: 0.15,
                            fontFamily: "Roboto",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        showTextButton == true
                            ? const SizedBox(
                                height: 12,
                              )
                            : Container(),
                        showTextButton == true
                            ? TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          ZekrDetailsScreen(
                                        zekrText: zekrText,
                                        zekrRepetition: zekrRepetition,
                                        videoPath: videoPath,
                                      ),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "المزيد",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xff5D2FBC),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Roboto",
                                  ),
                                ))
                            : Container(),
                      ]),
                ),
                const SizedBox(
                  height: 12,
                ),
                Text(
                  "$zekrRepetition",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xff1D1A23),
                    letterSpacing: 0.15,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    //!SECTION
  }
}
