import 'dart:io';
import 'dart:typed_data';
import 'package:get/get.dart';
import '../../../../common/controller_mixin.dart';
import 'package:image_picker/image_picker.dart';

class SaveProductImageController extends GetxController with ControllerMixin {
  final List<Uint8List> _photos = [];
  List<Uint8List> get photos => _photos;

  Future<void> openGallery() async {
    final images = await ImagePicker().pickMultiImage();
    if (images.isNotEmpty) {
      photos.addAll(
        images.map(
          (e) {
            final f = File(e.path);
            return f.readAsBytesSync();
          },
        ).toList(),
      );
      update();
    }
  }

  Future<void> openCamera() async {
    final image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      photos.add(File(image.path).readAsBytesSync());
      update();
    }
  }

  init(List<Uint8List> photos) {
    _photos.clear();
    _photos.addAll(photos);
    update();
  }
}
