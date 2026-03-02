import 'dart:typed_data';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class MyCacheManager extends CacheManager {
  static const key = 'smmsCache';

  static final MyCacheManager _instance = MyCacheManager._();

  factory MyCacheManager() => _instance;

  MyCacheManager._()
    : super(
        Config(
          key,
          stalePeriod: const Duration(days: 7),
          maxNrOfCacheObjects: 100,
        ),
      );

  static Future<Uint8List> fetchBytes(String url) async {
    final cached = await _instance.getFileFromCache(url);
    if (cached != null) {
      return await cached.file.readAsBytes();
    }

    final downloaded = await _instance.downloadFile(url);
    return await downloaded.file.readAsBytes();
  }
}
