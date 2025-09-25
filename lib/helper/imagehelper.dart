import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImageHelper {
  final ImagePicker _picker = ImagePicker();

  /// اختيار صورة من المعرض مع ضغط وتحويل إلى File
  Future<File?> pickFromGallery({bool compress = true}) async {
    final XFile? xfile = await _picker.pickImage(source: ImageSource.gallery);
    if (xfile != null) {
      File file = File(xfile.path); // تحويل XFile → File
      if (compress) {
        final File? compressed = await _compressImage(file);
        if (compressed != null) file = compressed;
      }
      if (await _checkFileSize(file)) return file;
    }
    return null;
  }

  /// التقاط صورة بالكاميرا مع ضغط وتحويل إلى File
  Future<File?> pickFromCamera({bool compress = true}) async {
    final XFile? xfile = await _picker.pickImage(source: ImageSource.camera);
    if (xfile != null) {
      File file = File(xfile.path); // تحويل XFile → File
      if (compress) {
        final File? compressed = await _compressImage(file);
        if (compressed != null) file = compressed;
      }
      if (await _checkFileSize(file)) return file;
    }
    return null;
  }

  /// دالة لضغط الصورة
  Future<File?> _compressImage(File file, {int quality = 70}) async {
    final dir = await getTemporaryDirectory();
    final targetPath = p.join(
      dir.path,
      '${DateTime.now().millisecondsSinceEpoch}_${p.basename(file.path)}',
    );

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: quality,
    );

    return File(result!.path.toString()); // File? جاهز
  }

  /// التحقق من حجم الصورة (< 2MB)
  Future<bool> _checkFileSize(File file) async {
    final bytes = await file.length();
    if (bytes > 2048 * 1024) {
      // 2MB
      print('Error: Image size ${bytes / 1024} KB exceeds 2MB limit.');
      return false;
    }
    return true;
  }
}
