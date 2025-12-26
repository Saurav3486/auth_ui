import 'package:flutter/material.dart';

/// Flexible centered container used by screens.
/// Set useCard: false to *not* draw a white card background (full-panel look).
class CenteredContainer extends StatelessWidget {
  final Widget child;
  final bool useCard; // if false -> no white card, just padding
  const CenteredContainer({Key? key, required this.child, this.useCard = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth =
          constraints.maxWidth >= 700 ? 520 : constraints.maxWidth * 0.94;
      return Center(
        child: Container(
          width: maxWidth,
          margin: EdgeInsets.symmetric(vertical: 20),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          decoration: useCard
              ? BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Colors.white
                      : Color(0xFF0D1115),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    if (Theme.of(context).brightness == Brightness.light)
                      BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 14,
                          offset: Offset(0, 8))
                  ],
                )
              : null,
          child: child,
        ),
      );
    });
  }
}
