import 'package:flutter/material.dart';

class ResizableSplitView extends StatefulWidget {
  final Widget left;
  final Widget right;

  const ResizableSplitView({
    super.key,
    required this.left,
    required this.right,
  });

  @override
  State<ResizableSplitView> createState() => _ResizableSplitViewState();
}

class _ResizableSplitViewState extends State<ResizableSplitView> {
  double leftRatio = 0.4;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;

        final leftWidth = totalWidth * leftRatio;
        final rightWidth = totalWidth - leftWidth - 8;

        return Row(
          children: [
            SizedBox(
              width: leftWidth,
              child: widget.left,
            ),

            MouseRegion(
              cursor: SystemMouseCursors.resizeColumn,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    leftRatio +=
                        details.delta.dx / totalWidth;

                    leftRatio = leftRatio.clamp(
                      0.2,
                      0.8,
                    );
                  });
                },
                child: Container(
                  width: 8,
                  color: Colors.transparent,
                  child: Center(
                    child: Container(
                      width: 3,
                      height: double.infinity,
                      color: Colors.white24,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(
              width: rightWidth,
              child: widget.right,
            ),
          ],
        );
      },
    );
  }
}