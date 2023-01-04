import 'dart:async';

import 'package:flutter/material.dart';

class Loader {
  static OverlayEntry overlayEntry(context, {var text = ""}) {
    OverlayEntry loader = OverlayEntry(builder: (context) {
      return Center(
        child: Material(
          color: Theme.of(context).primaryColor.withOpacity(0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  color: Colors.white,
                  backgroundColor: Color(0xFF6790D3),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  "$text",
                  style: const TextStyle(
                    color: Color(0xFF6790D3),
                    fontFamily: "Montserrat",
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
    return loader;
  }

  static hideLoader(OverlayEntry loader) {
    Timer(const Duration(seconds: 1), () {
      try {
        loader.remove();
      } catch (e) {}
    });
  }
}
