import 'package:flutter/material.dart';

import 'curved_edges.dart';

class GCurvedEdgeWidget extends StatelessWidget {
  const GCurvedEdgeWidget({
    super.key, this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: GCustomCurvedEdges(),
      child: child,
    );
  }
}