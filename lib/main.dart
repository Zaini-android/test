import 'package:flutter/material.dart';
import 'app.dart';
import 'data/datasources/image_remote_datasource.dart';
import 'presentation/providers/image_provider.dart';

void main() {
  final dataSource = ImageRemoteDataSource();
  final imageProvider = RandomImageProvider(dataSource);

  runApp(MyApp(imageProvider: imageProvider));
}
