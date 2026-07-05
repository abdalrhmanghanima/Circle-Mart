import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerNotifier extends Notifier<File?> {
  final ImagePicker _picker = ImagePicker();

  @override
  File? build() {
    return null;
  }

  Future<void> pickImage() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    state = File(image.path);
  }

  void removeImage() {
    state = null;
  }
}