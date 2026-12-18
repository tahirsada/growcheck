package com.globalshopaholics.growcheck

import android.content.ContentValues
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "growcheck/files").setMethodCallHandler { call, result ->
            if (call.method == "saveToDownloads") {
                try {
                    val name = call.argument<String>("name")!!
                    val bytes = call.argument<ByteArray>("bytes")!!
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                        val values = ContentValues().apply {
                            put(MediaStore.Downloads.DISPLAY_NAME, name)
                            put(MediaStore.Downloads.MIME_TYPE, "application/pdf")
                            put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/GrowAwareness")
                        }
                        val uri = contentResolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values)
                            ?: throw Exception("insert failed")
                        contentResolver.openOutputStream(uri)!!.use { it.write(bytes) }
                        result.success("Download/GrowAwareness/" + name)
                    } else {
                        val dir = File(getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS), "GrowAwareness")
                        dir.mkdirs()
                        val f = File(dir, name)
                        f.writeBytes(bytes)
                        result.success(f.absolutePath)
                    }
                } catch (e: Exception) {
                    result.error("save_failed", e.message, null)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
