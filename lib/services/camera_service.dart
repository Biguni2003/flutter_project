import 'package:image_picker/image_picker.dart';

class CameraService {
  static Future<XFile?> openCamera() async {
    final ImagePicker picker = ImagePicker();
    return await picker.pickImage(source: ImageSource.camera);
  }
}
