import 'package:flutter/material.dart';

/// Simple centered card container used by both screens.
class CenteredCard extends StatelessWidget {
  final Widget child;
  const CenteredCard({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth = constraints.maxWidth >= 700 ? 420 : constraints.maxWidth * 0.92;
      return Center(
        child: Container(
          width: maxWidth,
          margin: EdgeInsets.symmetric(vertical: 24),
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 22),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.light ? Colors.white : Color(0xFF0D1115),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              if (Theme.of(context).brightness == Brightness.light)
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: Offset(0, 8)),
            ],
          ),
          child: child,
        ),
      );
    });
  }
}
