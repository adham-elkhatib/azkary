//t2 Core Packages Imports
import 'package:flutter/material.dart';

import '../../../azkar.dart';
import '../../Components/azkar_card.dart';
import '../../Components/zekr_card.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class AzkarDetailsScreen extends StatelessWidget {
  //SECTION - Widget Arguments
  final int mainIndex;
  final int azkarCount;

  //!SECTION
  //
  const AzkarDetailsScreen({
    Key? key,
    required this.azkarCount,
    required this.mainIndex,
  }) : super(
          key: key,
        );

  //SECTION - Stateless functions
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
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: SafeArea(
            child: SizedBox(
              height: kToolbarHeight,
              width: double.infinity,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: SizedBox(
            width: w,
            height: h,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    azkarCard(azkarTitles[mainIndex], false),
                    const SizedBox(
                      height: 16,
                    ),
                    Container(
                      width: double.infinity,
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
                      child: const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "التكرار",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff79747E),
                                letterSpacing: 0.15,
                                fontFamily: "Roboto",
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "الذكر",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff79747E),
                                letterSpacing: 0.15,
                                fontFamily: "Roboto",
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Column(
                      children: List.generate(
                        azkarCount,
                        (subIndex) => ZekrCard(
                          zekrText: azkarText[mainIndex][subIndex].value,
                          zekrRepetition:
                              "${azkarText[mainIndex][subIndex].key}",
                          videoPath: "assets/videos/$subIndex.mp4",
                          showTextButton: true,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )));
    //!SECTION
  }
}
