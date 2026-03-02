// import 'dart:convert';
// import 'dart:typed_data';
//
// import 'package:universal_html/html.dart' as html;
//
// void downloadBytesAsFile(Uint8List bytes, String fileName) {
//   final content = base64Encode(bytes);
//
//   final html.AnchorElement anchor =
//       html.AnchorElement(
//           href:
//               'data:application/octet-stream;charset=utf-16le;base64,$content',
//         )
//         ..setAttribute('download', fileName)
//         ..click();
//
//   anchor.remove();
// }
