import 'package:flutter/material.dart';
import '../models/image_model.dart';
import '../services/api_service.dart';

class ImageListProvider with ChangeNotifier {
  List<ImageModel> _images = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ImageModel> get images => _images;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final ApiService _apiService = ApiService();

  Future<void> loadImages() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _images = await _apiService.fetchImages();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
