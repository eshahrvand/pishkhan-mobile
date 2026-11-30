package com.example.pishkhan_mobile

import android.app.Activity
import android.content.Intent
import android.provider.OpenableColumns
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** SAF import/export: no storage permission or retained financial-file copy. */
class CsvDocuments(private val activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "pishkhan/csv_documents")
    private var pending: MethodChannel.Result? = null
    private var exportBytes: ByteArray? = null
    private val importCode = 8242
    private val exportCode = 8243

    init {
        channel.setMethodCallHandler { call, result ->
            if (call.method != "pickCsv" && call.method != "saveCsv") {
                result.notImplemented()
            } else if (pending != null) {
                result.error("picker-busy", null, null)
            } else {
                val exporting = call.method == "saveCsv"
                val name = call.argument<String>("name") ?: "supporter-template.csv"
                val bytes = if (exporting) call.argument<ByteArray>("bytes") else null
                if (exporting && (bytes == null || bytes.size > 102400 || !name.endsWith(".csv") || name.contains('/') || name.contains('\\'))) {
                    result.error("file-invalid", null, null)
                } else {
                    pending = result
                    exportBytes = bytes
                    try {
                        val intent = Intent(if (exporting) Intent.ACTION_CREATE_DOCUMENT else Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = if (exporting) "text/csv" else "*/*"
                            if (exporting) putExtra(Intent.EXTRA_TITLE, name)
                            else putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("text/csv", "text/comma-separated-values", "text/plain", "application/csv", "application/vnd.ms-excel"))
                        }
                        activity.startActivityForResult(intent, if (exporting) exportCode else importCode)
                    } catch (_: Exception) {
                        pending = null; exportBytes = null
                        result.error("picker-unavailable", null, null)
                    }
                }
            }
        }
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != importCode && requestCode != exportCode) return false
        val result = pending ?: return true
        val bytesToExport = exportBytes
        pending = null; exportBytes = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) { result.success(null); return true }
        try {
            if (requestCode == exportCode) {
                val stream = activity.contentResolver.openOutputStream(uri) ?: error("file-unavailable")
                stream.use { it.write(bytesToExport ?: error("file-invalid")) }
                result.success(null)
            } else {
                var name = "recipients.csv"
                var size = 0L
                activity.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE), null, null, null)?.use { cursor ->
                    if (cursor.moveToFirst()) { name = cursor.getString(0); if (!cursor.isNull(1)) size = cursor.getLong(1) }
                }
                if (!name.lowercase().endsWith(".csv") || size > 102400) error("file-invalid")
                val output = java.io.ByteArrayOutputStream()
                channel.invokeMethod("readProgress", mapOf("name" to name, "size" to size, "read" to 0))
                val stream = activity.contentResolver.openInputStream(uri) ?: error("file-unavailable")
                stream.use {
                    val buffer = ByteArray(4096)
                    var count = it.read(buffer)
                    while (count != -1) {
                        if (output.size() + count > 102400) error("file-invalid")
                        output.write(buffer, 0, count)
                        channel.invokeMethod("readProgress", mapOf("name" to name, "size" to size, "read" to output.size()))
                        count = it.read(buffer)
                    }
                }
                if (output.size() == 0) error("file-invalid")
                result.success(mapOf("name" to name, "bytes" to output.toByteArray()))
            }
        } catch (_: Exception) { result.error("file-unavailable", null, null) }
        return true
    }
}
