import 'package:flutter/material.dart';
import '../../data/datasources/image_remote_datasource.dart';
import '../../data/models/image_response_model.dart';

class RandomImageProvider extends ChangeNotifier {
  final ImageRemoteDataSource dataSource;

  RandomImageProvider(this.dataSource);

  ImageResponseModel? currentImage;
  bool isLoading = false;
  String? error;
  Color? dominantColor;

  Future<void> fetchRandomImage() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      currentImage = await dataSource.getRandomImage();
      error = null;
    } catch (e) {
      error = e.toString().replaceAll('Exception: ', '');
      currentImage = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateDominantColor(Color? color) {
    dominantColor = color;
    notifyListeners();
  }
}
