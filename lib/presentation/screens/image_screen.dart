import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/image_provider.dart';
import '../widgets/image_display_widget.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RandomImageProvider>().fetchRandomImage();
    });
  }

  Color _getBackgroundColor(Color? dominantColor, Brightness brightness) {
    if (dominantColor == null) {
      return brightness == Brightness.dark
          ? Colors.grey[900]!
          : Colors.grey[100]!;
    }

    var bg = dominantColor.withOpacity(0.3);
    if (brightness == Brightness.dark) {
      bg = Color.lerp(bg, Colors.black, 0.3)!;
    } else {
      bg = Color.lerp(bg, Colors.white, 0.2)!;
    }
    return bg;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RandomImageProvider>(
      builder: (context, provider, _) {
        final brightness = Theme.of(context).brightness;
        final bgColor = _getBackgroundColor(provider.dominantColor, brightness);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          color: bgColor,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (provider.isLoading)
                        const SizedBox(
                          width: 200,
                          height: 200,
                          child: CircularProgressIndicator(),
                        )
                      else if (provider.error != null)
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.red[300]!),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.red[400],
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  provider.error!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.red[700],
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else if (provider.currentImage != null)
                        ImageDisplayWidget(
                          imageUrl: provider.currentImage!.url,
                          imageProvider: provider,
                        ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () => provider.fetchRandomImage(),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 48,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          backgroundColor: brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                          foregroundColor: brightness == Brightness.dark
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: const Text(
                          'Another',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
