import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/platform/csv_documents.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/supporter_csv.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('pishkhan/csv_documents');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));
  test('native selection relays genuine read progress, returns immutable bytes and supports cancel', () async {
    final selected = Completer<Map<String, Object?>>();
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => selected.future,
    );
    final progress = <(String, int, int)>[];
    final pending = CsvDocuments.pickCsv(
      onProgress: (name, size, read) => progress.add((name, size, read)),
    );
    final delivered = Completer<void>();
    ServicesBinding.instance.channelBuffers.push(
      channel.name,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('readProgress', {
          'name': 'x.csv',
          'size': 100,
          'read': 40,
        }),
      ),
      (_) => delivered.complete(),
    );
    await delivered.future;
    expect(progress, [('x.csv', 100, 40)]);
    final bytes = supporterTemplateBytes();
    selected.complete({'name': 'x.csv', 'bytes': bytes});
    final file = await pending;
    expect(file!.name, 'x.csv');
    expect(file.bytes, bytes);
    bytes[0] = 0;
    expect(file.bytes[0], isNot(0));
    messenger.setMockMethodCallHandler(channel, (_) async => null);
    expect(await CsvDocuments.pickCsv(onProgress: (_, _, _) {}), isNull);
  });
  test(
    'native template save uses exact CSV schema and surfaces platform failure',
    () async {
      MethodCall? sent;
      messenger.setMockMethodCallHandler(channel, (call) async {
        sent = call;
        return null;
      });
      expect(
        await CsvDocuments.saveCsv(
          'supporter-template.csv',
          supporterTemplateBytes(),
        ),
        isA<Success<void>>(),
      );
      expect(sent!.method, 'saveCsv');
      expect((sent!.arguments as Map)['bytes'], supporterTemplateBytes());
      messenger.setMockMethodCallHandler(
        channel,
        (_) async => throw PlatformException(code: 'unavailable'),
      );
      expect(
        await CsvDocuments.saveCsv(
          'supporter-template.csv',
          supporterTemplateBytes(),
        ),
        isA<Err<void>>(),
      );
    },
  );
}
