import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;

import '../../../Data/Model/Surah/surah.dart';

class SurahPage extends StatelessWidget {
  final Surah surah;

  const SurahPage({super.key, required this.surah});

  String getVerseEndSymbol(int verseNumber, {bool arabicNumeral = true}) {
    var arabicNumeric = '';
    var digits = verseNumber.toString().split("").toList();

    if (!arabicNumeral) return '\u06dd${verseNumber.toString()}';

    const Map arabicNumbers = {
      "0": "٠",
      "1": "١",
      "2": "٢",
      "3": "٣",
      "4": "٤",
      "5": "٥",
      "6": "٦",
      "7": "٧",
      "8": "٨",
      "9": "٩",
    };

    for (var e in digits) {
      arabicNumeric += arabicNumbers[e];
    }

    return '\u06dd$arabicNumeric';
  }

  @override
  Widget build(BuildContext context) {
    int versesCount = surah.versesCount;
    int surahIndex = surah.id;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          minimum: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: header(),
              ),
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
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "الاية",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff79747E),
                          letterSpacing: 0.15,
                          fontFamily: "Roboto",
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "رقم الاية",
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
              Column(
                children: List.generate(
                  versesCount,
                  (verse) => Padding(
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8),
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  ' ${quran.getVerse(surahIndex, verse + 1, verseEndSymbol: false)} ',
                                  style: const TextStyle(
                                    fontFamily: 'Kitab',
                                    fontSize: 25,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Text(
                                getVerseEndSymbol(verse + 1),
                                style: const TextStyle(
                                  fontFamily: 'Kitab',
                                  fontSize: 25,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget header() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          surah.arabicName,
          style: const TextStyle(
            fontFamily: 'Aldhabi',
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          ' ${quran.basmala} ',
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontFamily: 'NotoNastaliqUrdu',
            fontSize: 24,
          ),
        ),
      ],
    );
  }
}
