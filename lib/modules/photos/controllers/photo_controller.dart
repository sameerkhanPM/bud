import 'dart:convert';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';

class PhotoController extends GetxController {
  final List<String> _photos = [];
  List<String> get photos => _photos;

  @override
  void onInit() {
    super.onInit();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    for (int i = 1; i <= 9; i++) {
      _photos.add('assets/images/photo_$i.png');
    }

    String? saved = await CacheManager.instance.getData(AppConstants.photos);
    if (saved != null && saved.isNotEmpty) {
      try {
        List<dynamic> decoded = jsonDecode(saved);
        _photos.addAll(decoded.cast<String>());
      } catch (e) {
        // ignore
      }
    }
    update();
  }

  Future<void> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    
    if (image != null) {
      _photos.add(image.path);
      await _savePhotos();
      update();
    }
  }

  Future<void> _savePhotos() async {
    if (_photos.length > 9) {
      final customPhotos = _photos.sublist(9);
      final encoded = jsonEncode(customPhotos);
      await CacheManager.instance.saveData(AppConstants.photos, encoded);
    }
  }
}
