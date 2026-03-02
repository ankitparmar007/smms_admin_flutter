import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PageTransition extends CustomTransitionPage {
  PageTransition({required super.child, super.key})
    : super(
        transitionDuration: Durations.medium4,
        reverseTransitionDuration: Durations.medium4,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
          // return SlideTransition(
          //   position: animation.drive(
          //     Tween<Offset>(
          //       begin: const Offset(1, 0),
          //       end: const Offset(0, 0),
          //     ),
          //   ),
          //   child: child,
          // );
        },
      );
}
