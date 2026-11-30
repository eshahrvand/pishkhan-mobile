import 'package:flutter/services.dart';

import '../result/failure.dart';
import '../result/result.dart';
import 'selected_document.dart';

typedef CsvReadProgress = void Function(String name, int size, int read);

/// Flutter resource adapter. Selection/progress policy remains in the flow.
abstract final class CsvDocuments {
  static const _channel = MethodChannel('pishkhan/csv_documents');
  static Future<SelectedDocument?> pickCsv({
    required CsvReadProgress onProgress,
  }) async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'readProgress') {
        final data = Map<String, Object?>.from(call.arguments as Map);
        onProgress(
          data['name']! as String,
          data['size']! as int,
          data['read']! as int,
        );
      }
    });
    try {
      final file = await _channel.invokeMapMethod<String, Object?>('pickCsv');
      return file == null
          ? null
          : SelectedDocument(
              name: file['name']! as String,
              bytes: file['bytes']! as Uint8List,
            );
    } finally {
      _channel.setMethodCallHandler(null);
    }
  }

  static Future<Result<void>> saveCsv(String name, Uint8List bytes) async {
    try {
      await _channel.invokeMethod<void>('saveCsv', {
        'name': name,
        'bytes': bytes,
      });
      return const Success(null);
    } on PlatformException {
      return const Err(DataFailure('supporter.csv.download_unavailable'));
    } on MissingPluginException {
      return const Err(DataFailure('supporter.csv.download_unavailable'));
    }
  }
}
