import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/image_provider.dart';
import 'presentation/screens/image_screen.dart';

class MyApp extends StatelessWidget {
  final RandomImageProvider imageProvider;

  const MyApp({super.key, required this.imageProvider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: imageProvider,
      child: MaterialApp(
        title: 'Random Image Viewer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        themeMode: ThemeMode.system,
        home: const ImageScreen(),
      ),
    );
  }
}
