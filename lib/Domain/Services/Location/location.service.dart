import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../Helpers/SnackBar/snackbar.helper.dart';

class LocationService {
//
//
  Position? currentPosition;

//
  checkServiceEnabled() {}

//
  Future<bool> checkPermission(BuildContext context,
      {required String? title,
      required String? content,
      required String? acceptAction,
      required String? rejectAction,
      required String? rejectMessage}) async {
    bool flag = false;

    await Geolocator.checkPermission().then((p) async {
      if (p == LocationPermission.denied ||
          p == LocationPermission.deniedForever) {
        return showDialog<bool>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(title!),
              content: Text(
                content!,
              ),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    textStyle: Theme.of(context).textTheme.labelLarge,
                  ),
                  child: Text(rejectAction!),
                  onPressed: () {
                    SnackbarHelper.showTemplated(context,
                        title: rejectMessage!);
                    Navigator.of(context).pop();
                    flag = false;
                  },
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    textStyle: Theme.of(context).textTheme.labelLarge,
                  ),
                  child: Text(acceptAction!),
                  onPressed: () async {
                    await Geolocator.requestPermission();
                    Navigator.of(context).pop();
                    flag = true;
                  },
                ),
              ],
            );
          },
        );
      } else {
        flag = true;
      }
    });
    return flag;
  }

//
  Future<LatLng> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    currentPosition = position;
    LatLng pos = LatLng(position.latitude, position.longitude);
    return pos;
  }
}
