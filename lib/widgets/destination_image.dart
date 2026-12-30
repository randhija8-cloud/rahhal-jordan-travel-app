import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/scene_art.dart';

/// Local photo of a destination (`assets/images/destinations/<id>.jpg`).
///
/// If the file is missing, the hand-painted [SceneArt] is drawn instead, so a
/// destination without a photo still looks good and nothing ever crashes.
/// To use your own photos, drop JPGs with the same file names in that folder.
class DestinationImage extends StatelessWidget {
  const DestinationImage({
    super.key,
    required this.destination,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final Destination destination;
  final BoxFit fit;
  final BorderRadius borderRadius;

  static String assetFor(String id) => 'assets/images/destinations/$id.jpg';

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox.expand(
        child: Image.asset(
          assetFor(destination.id),
          fit: fit,
          gaplessPlayback: true,
          errorBuilder: (_, __, ___) => SceneArt(type: destination.scene),
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded) return child;
            return AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 300),
              child: child,
            );
          },
        ),
      ),
    );
  }
}
