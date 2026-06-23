import 'package:flutter/material.dart';

class NavigationHelper {
  static Future slideTo(
    BuildContext context,
    Widget page,
  ) {
    return Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration:
            const Duration(
          milliseconds: 300,
        ),

        pageBuilder: (
          context,
          animation,
          secondaryAnimation,
        ) =>
            page,

        transitionsBuilder: (
          context,
          animation,
          secondaryAnimation,
          child,
        ) {
          return SlideTransition(
            position:
                Tween<Offset>(
              begin:
                  const Offset(1, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve:
                    Curves.easeInOut,
              ),
            ),
            child: child,
          );
        },
      ),
    );
  }
}