import 'package:image/image.dart' as img;

/// True for a 4-channel (CMYK) JPEG: the pdf package draws those as a
/// garbled gray image, so logo uploads reject them.
bool isCmykJpeg(List<int> bytes) {
  final jpeg = img.JpegData();
  if (!jpeg.validate(bytes)) return false;
  jpeg.read(bytes);
  return jpeg.frame?.components.length == 4;
}
