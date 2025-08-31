//t2 Core Packages Imports
import 'package:azkar/Presentation/Screens/azkar/azan.dart';
import 'package:flutter/material.dart';

import '../../../azkar.dart';
import '../../Components/azkar_card.dart';
import '../Quran/quran_home.dart';
import '../wodo2 Screen/wodo2.screen.dart';
import 'azkar_details.screen.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class AllAzkarScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const AllAzkarScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<AllAzkarScreen> createState() => _AllAzkarScreenState();
}

class _AllAzkarScreenState extends State<AllAzkarScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  //t2 --State
  //
  //t2 --Constants
  //t2 --Constants
  //!SECTION

  @override
  void initState() {
    super.initState();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --Controllers & Listeners
    //t2 --Controllers & Listeners
    //
    //t2 --State
    //t2 --State
    //
    //t2 --Late & Async Initializers
    //t2 --Late & Async Initializers
    //!SECTION
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --State
    //t2 --State
    //!SECTION
  }

  //SECTION - Stateless functions
  //!SECTION

  //SECTION - Action Callbacks
  //!SECTION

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
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "الأذكار",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 22,
              fontFamily: "Roboto",
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Column(children: [
                // Azkar Screen
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                AzkarDetailsScreen(
                              mainIndex: 0,
                              azkarCount: azkarText[0].length,
                            ),
                          ),
                        );
                      },
                      child: azkarCard(azkarTitles[0], true)),
                ),
                // Azan Screen
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) => AzanScreen(
                              azanText: azkarText[1][0].value,
                              videoPath: "assets/videos/azan.mp4",
                            ),
                          ),
                        );
                      },
                      child: azkarCard(azkarTitles[1], true)),
                ),
                // wodoo
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                const Wodoo2Screen(
                              videoPath: "assets/videos/wodoo2_1.mp4",
                              videoPath2: "assets/videos/wodoo2_2.mp4",
                            ),
                          ),
                        );
                      },
                      child: azkarCard(azkarTitles[2], true)),
                ),
                // Quran Screen
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              const QuranHomeScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: ShapeDecoration(
                        color: const Color(0xff73537A),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                              width: 1, color: Color(0xFFCAC4D0)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(21.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,
                            ),
                            Text(
                              "الورد القرأني",
                              style: TextStyle(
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
                    ),
                  ),
                ),
              ]),
              // quran Screen
            ],
          ),
        ),
      ),
    );
    //!SECTION
  }

  @override
  void dispose() {
    //SECTION - Disposable variables
    //!SECTION
    super.dispose();
  }
}
