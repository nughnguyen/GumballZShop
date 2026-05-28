import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class GPrimaryHeaderContainer extends StatelessWidget {
  const GPrimaryHeaderContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GCurvedEdgeWidget(
      child: Container(
        color: GColors.primaryColor,
        // Đã sửa lại thành GColors.primary đồng bộ với các file trước của bạn
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: 400,
          child: Stack(
            children: [
              /// Các vòng tròn trang trí ở góc Background
              Positioned(
                top: -150,
                right: -250,
                child: GCircularContainer(
                  backgroundColor: GColors.textWhite.withValues(alpha: 0.1),
                ),
              ),
              Positioned(
                top: 100,
                right: -300,
                child: GCircularContainer(
                  backgroundColor: GColors.textWhite.withValues(alpha: 0.1),
                ),
              ),
            ],
          ), // Stack
        ), // SizedBox
      ), // Container
    );
  }
}
