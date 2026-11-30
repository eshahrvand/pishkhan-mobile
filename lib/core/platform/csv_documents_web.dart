import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import '../result/failure.dart';
import '../result/result.dart';
import 'selected_document.dart';

typedef CsvReadProgress = void Function(String name, int size, int read);

@JS('document.createElement')
external JSObject _createElement(String tag);
@JS('URL.createObjectURL')
external String _createObjectUrl(_Blob blob);
@JS('URL.revokeObjectURL')
external void _revokeObjectUrl(String url);

@JS('Blob')
extension type _Blob._(JSObject _) implements JSObject {
  external factory _Blob(JSArray<JSAny?> parts, JSObject options);
}

@JS()
extension type _Input(JSObject _) implements JSObject {
  external set type(String value);
  external set accept(String value);
  external set onchange(JSFunction? value);
  external set oncancel(JSFunction? value);
  external _Files? get files;
  external void click();
  external void remove();
}

@JS()
extension type _Files(JSObject _) implements JSObject {
  external _File? item(int index);
}

@JS()
extension type _File(JSObject _) implements JSObject {
  external String get name;
  external int get size;
}

@JS('FileReader')
extension type _Reader._(JSObject _) implements JSObject {
  external factory _Reader();
  external set onload(JSFunction? value);
  external set onerror(JSFunction? value);
  external set onprogress(JSFunction? value);
  external JSArrayBuffer get result;
  external void readAsArrayBuffer(_File file);
}

@JS()
extension type _Progress(JSObject _) implements JSObject {
  external int get loaded;
  external int get total;
}

@JS()
extension type _Anchor(JSObject _) implements JSObject {
  external set href(String value);
  external set download(String value);
  external void click();
  external void remove();
}

abstract final class CsvDocuments {
  static Future<SelectedDocument?> pickCsv({
    required CsvReadProgress onProgress,
  }) {
    final completer = Completer<SelectedDocument?>();
    final input = _Input(_createElement('input'));
    input.type = 'file';
    input.accept = '.csv,text/csv';
    void disposeInput() {
      input.onchange = null;
      input.oncancel = null;
      input.remove();
    }

    input.oncancel = (() {
      disposeInput();
      completer.complete(null);
    }).toJS;
    input.onchange = (() {
      final file = input.files?.item(0);
      disposeInput();
      if (file == null) {
        completer.complete(null);
        return;
      }
      if (file.size == 0 ||
          file.size > 102400 ||
          !file.name.toLowerCase().endsWith('.csv')) {
        completer.completeError(StateError('file-invalid'));
        return;
      }
      final reader = _Reader();
      void disposeReader() {
        reader.onload = null;
        reader.onerror = null;
        reader.onprogress = null;
      }

      onProgress(file.name, file.size, 0);
      reader.onprogress = ((_Progress event) {
        onProgress(file.name, file.size, event.loaded);
      }).toJS;
      reader.onerror = (() {
        disposeReader();
        completer.completeError(StateError('file-unavailable'));
      }).toJS;
      reader.onload = (() {
        final bytes = reader.result.toDart.asUint8List();
        disposeReader();
        completer.complete(SelectedDocument(name: file.name, bytes: bytes));
      }).toJS;
      reader.readAsArrayBuffer(file);
    }).toJS;
    input.click();
    return completer.future;
  }

  static Future<Result<void>> saveCsv(String name, Uint8List bytes) async {
    try {
      final blob = _Blob(
        [bytes.toJS].toJS,
        {'type': 'text/csv;charset=utf-8'}.jsify()! as JSObject,
      );
      final url = _createObjectUrl(blob);
      final anchor = _Anchor(_createElement('a'));
      anchor.href = url;
      anchor.download = name;
      anchor.click();
      anchor.remove();
      Timer.run(() => _revokeObjectUrl(url));
      return const Success(null);
    } catch (_) {
      return const Err(DataFailure('supporter.csv.download_unavailable'));
    }
  }
}
