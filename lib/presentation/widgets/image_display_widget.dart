import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:palette_generator/palette_generator.dart';
import '../providers/image_provider.dart';

class ImageDisplayWidget extends StatefulWidget {
  final String imageUrl;
  final RandomImageProvider imageProvider;

  const ImageDisplayWidget({
    super.key,
    required this.imageUrl,
    required this.imageProvider,
  });

  @override
  State<ImageDisplayWidget> createState() => _ImageDisplayWidgetState();
}

class _ImageDisplayWidgetState extends State<ImageDisplayWidget> {
  @override
  void initState() {
    super.initState();
    _extractColors();
  }

  @override
  void didUpdateWidget(ImageDisplayWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _extractColors();
    }
  }

  Future<void> _extractColors() async {
    try {
      final imageProvider = CachedNetworkImageProvider(widget.imageUrl);
      final palette = await PaletteGenerator.fromImageProvider(imageProvider);
      if (mounted) {
        widget.imageProvider.updateDominantColor(palette.dominantColor?.color);
      }
    } catch (e) {
      if (mounted) {
        widget.imageProvider.updateDominantColor(null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.of(context).size.width * 0.8).clamp(200.0, 400.0);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl: widget.imageUrl,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(
            color: Colors.grey[300],
            child: const Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (_, __, ___) => Container(
            color: Colors.grey[300],
            child: const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.grey,
            ),
          ),
          fadeInDuration: const Duration(milliseconds: 300),
        ),
      ),
    );
  }
}
