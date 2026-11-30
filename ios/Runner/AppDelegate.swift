import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate, UIDocumentPickerDelegate {
  private var documentResult: FlutterResult?
  private var csvDocuments: CsvDocuments?
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    csvDocuments = CsvDocuments(messenger: engineBridge.applicationRegistrar.messenger())
    let documents = FlutterMethodChannel(name: "pishkhan/document_picker",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    documents.setMethodCallHandler { [weak self] call, result in
      guard call.method == "pickSpreadsheet" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let self = self, self.documentResult == nil,
        var presenter = UIApplication.shared.connectedScenes
          .compactMap({ $0 as? UIWindowScene }).flatMap({ $0.windows })
          .first(where: { $0.isKeyWindow })?.rootViewController else {
        result(FlutterError(code: "picker-unavailable", message: nil, details: nil))
        return
      }
      while let presented = presenter.presentedViewController { presenter = presented }
      self.documentResult = result
      let picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType(filenameExtension: "xls") ?? .spreadsheet], asCopy: true)
      picker.delegate = self
      picker.allowsMultipleSelection = false
      presenter.present(picker, animated: true)
    }
    let linksChannel = FlutterMethodChannel(
      name: "pishkhan/external_links",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    linksChannel.setMethodCallHandler { call, result in
      guard call.method == "openRegistry" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let url = URL(string: "https://amlak.mrud.ir") else {
        result(FlutterError(code: "browser-unavailable", message: nil, details: nil))
        return
      }
      UIApplication.shared.open(url) { opened in
        result(opened ? nil : FlutterError(code: "browser-unavailable", message: nil, details: nil))
      }
    }
    let channel = FlutterMethodChannel(
      name: "pishkhan/platform_share",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "shareText" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let text = call.arguments as? String,
        var presenter = UIApplication.shared.connectedScenes
          .compactMap({ $0 as? UIWindowScene })
          .flatMap({ $0.windows })
          .first(where: { $0.isKeyWindow })?.rootViewController
      else {
        result(FlutterError(code: "share-unavailable", message: nil, details: nil))
        return
      }
      while let presented = presenter.presentedViewController {
        presenter = presented
      }
      let controller = UIActivityViewController(activityItems: [text], applicationActivities: nil)
      if let popover = controller.popoverPresentationController {
        popover.sourceView = presenter.view
        popover.sourceRect = CGRect(x: presenter.view.bounds.midX, y: presenter.view.bounds.midY, width: 1, height: 1)
        popover.permittedArrowDirections = []
      }
      presenter.present(controller, animated: true) { result(nil) }
    }
  }
  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    let result = documentResult
    documentResult = nil
    result?(nil)
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    let result = documentResult
    documentResult = nil
    guard let url = urls.first else { result?(nil); return }
    let access = url.startAccessingSecurityScopedResource()
    defer {
      if access { url.stopAccessingSecurityScopedResource() }
      // asCopy creates a temporary picker copy; do not retain financial files on disk.
      try? FileManager.default.removeItem(at: url)
    }
    do {
      let size = try url.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
      guard size > 0 && size <= 102400 else {
        result?(FlutterError(code: "file-invalid", message: nil, details: nil)); return
      }
      let data = try Data(contentsOf: url)
      result?(["name": url.lastPathComponent, "bytes": FlutterStandardTypedData(bytes: data)])
    } catch {
      result?(FlutterError(code: "file-unavailable", message: nil, details: nil))
    }
  }

}

/// Dedicated CSV import/export keeps the existing spreadsheet picker unchanged.
private final class CsvDocuments: NSObject, UIDocumentPickerDelegate {
  private let channel: FlutterMethodChannel
  private var pending: FlutterResult?
  private var exportDirectory: URL?
  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "pishkhan/csv_documents", binaryMessenger: messenger)
    super.init()
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "pickCsv" || call.method == "saveCsv" else { result(FlutterMethodNotImplemented); return }
      guard let self = self, self.pending == nil,
        var presenter = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene })
          .flatMap({ $0.windows }).first(where: { $0.isKeyWindow })?.rootViewController else {
        result(FlutterError(code: "picker-unavailable", message: nil, details: nil)); return
      }
      while let presented = presenter.presentedViewController { presenter = presented }
      do {
        let picker: UIDocumentPickerViewController
        if call.method == "saveCsv" {
          guard let args = call.arguments as? [String: Any], let name = args["name"] as? String,
            let bytes = args["bytes"] as? FlutterStandardTypedData, bytes.data.count <= 102400,
            name.hasSuffix(".csv"), !name.contains("/"), !name.contains("\\") else {
            result(FlutterError(code: "file-invalid", message: nil, details: nil)); return
          }
          let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
          try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
          self.exportDirectory = directory
          let url = directory.appendingPathComponent(name)
          try bytes.data.write(to: url)
          picker = UIDocumentPickerViewController(forExporting: [url], asCopy: true)
        } else {
          picker = UIDocumentPickerViewController(forOpeningContentTypes: [.commaSeparatedText, .plainText], asCopy: true)
        }
        self.pending = result
        picker.delegate = self
        picker.allowsMultipleSelection = false
        presenter.present(picker, animated: true)
      } catch {
        self.cleanupExport()
        result(FlutterError(code: "file-unavailable", message: nil, details: nil))
      }
    }
  }
  private func cleanupExport() {
    if let directory = exportDirectory { try? FileManager.default.removeItem(at: directory) }
    exportDirectory = nil
  }
  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    let result = pending; pending = nil
    cleanupExport(); result?(nil)
  }
  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    let result = pending; pending = nil
    if exportDirectory != nil { cleanupExport(); result?(nil); return }
    guard let url = urls.first else { result?(nil); return }
    let access = url.startAccessingSecurityScopedResource()
    defer { if access { url.stopAccessingSecurityScopedResource() }; try? FileManager.default.removeItem(at: url) }
    do {
      let size = try url.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
      guard url.pathExtension.lowercased() == "csv", size > 0 && size <= 102400 else {
        result?(FlutterError(code: "file-invalid", message: nil, details: nil)); return
      }
      channel.invokeMethod("readProgress", arguments: ["name": url.lastPathComponent, "size": size, "read": 0])
      let handle = try FileHandle(forReadingFrom: url)
      defer { try? handle.close() }
      var data = Data()
      while true {
        let chunk = try handle.read(upToCount: 4096) ?? Data()
        if chunk.isEmpty { break }
        guard data.count + chunk.count <= 102400 else {
          result?(FlutterError(code: "file-invalid", message: nil, details: nil)); return
        }
        data.append(chunk)
        channel.invokeMethod("readProgress", arguments: ["name": url.lastPathComponent, "size": size, "read": data.count])
      }
      guard !data.isEmpty else {
        result?(FlutterError(code: "file-invalid", message: nil, details: nil)); return
      }
      result?(["name": url.lastPathComponent, "bytes": FlutterStandardTypedData(bytes: data)])
    } catch { result?(FlutterError(code: "file-unavailable", message: nil, details: nil)) }
  }
}
