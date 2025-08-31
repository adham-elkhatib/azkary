//t2 Core Packages Imports
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../Components/azkar_card.dart';
import '../../Components/zekr_card.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class ZekrDetailsScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  final String zekrText;
  final String? zekrRepetition;
  final String videoPath;

  const ZekrDetailsScreen({
    super.key,
    required this.zekrText,
    required this.zekrRepetition,
    required this.videoPath,
  });

  @override
  State<ZekrDetailsScreen> createState() => _ZekrDetailsScreenState();
}

class _ZekrDetailsScreenState extends State<ZekrDetailsScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        setState(() {});
      });
    _controller.setLooping(true);
    super.initState();
  }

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
                azkarCard("التفاصيل", false),
                const SizedBox(
                  height: 16,
                ),
                ZekrCard(
                  zekrText: widget.zekrText,
                  zekrRepetition: widget.zekrRepetition,
                  showTextButton: false,
                  videoPath: '',
                ),
                const SizedBox(
                  height: 16,
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _controller.value.isInitialized
                      ? GestureDetector(
                          onTap: () {
                            setState(() {
                              if (_controller.value.isPlaying) {
                                _controller.pause();
                              } else {
                                _controller.play();
                              }
                            });
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: _controller.value.aspectRatio,
                                child: VideoPlayer(_controller),
                              ),
                              _controller.value.isPlaying
                                  ? Container()
                                  : Container(
                                      decoration: const ShapeDecoration(
                                          color: Color(0xff73537A),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(200),
                                            ),
                                          )),
                                      child: IconButton(
                                        icon: Icon(
                                          _controller.value.isPlaying
                                              ? null
                                              : Icons.play_arrow,
                                          size: 40,
                                          color: Colors.grey,
                                        ),
                                        color: const Color(0xff73537A),
                                        onPressed: () {
                                          setState(() {
                                            if (_controller.value.isPlaying) {
                                              _controller.pause();
                                            } else {
                                              _controller.play();
                                            }
                                          });
                                        },
                                      ),
                                    ),
                            ],
                          ),
                        )
                      : const CircularProgressIndicator(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    //!SECTION
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
