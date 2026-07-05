import 'dart:io';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final imagePickerProvider =
NotifierProvider<ImagePickerNotifier, File?>(
  ImagePickerNotifier.new,
);