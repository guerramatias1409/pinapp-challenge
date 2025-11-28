package com.example.pinapp_challenge

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class MainActivity: FlutterActivity() {

    private val CHANNEL = "comments_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getComments" -> {
                        val postId = call.argument<Int>("postId")
                        if (postId == null) {
                            result.error("INVALID_ARGS", "postId is required", null)
                        } else {
                            fetchComments(postId, result)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun fetchComments(postId: Int, result: MethodChannel.Result) {
        Thread {
            try {
                val url = URL("https://jsonplaceholder.typicode.com/comments?postId=$postId")
                val conn = url.openConnection() as HttpURLConnection
                conn.requestMethod = "GET"
                conn.connectTimeout = 10000
                conn.readTimeout = 10000

                val responseCode = conn.responseCode
                if (responseCode != HttpURLConnection.HTTP_OK) {
                    runOnUiThread {
                        result.error("HTTP_ERROR", "Response code: $responseCode", null)
                    }
                    return@Thread
                }

                val reader = BufferedReader(InputStreamReader(conn.inputStream))
                val response = StringBuilder()
                var line: String? = reader.readLine()
                while (line != null) {
                    response.append(line)
                    line = reader.readLine()
                }
                reader.close()

                val jsonArray = JSONArray(response.toString())
                val list = ArrayList<Map<String, Any?>>()

                for (i in 0 until jsonArray.length()) {
                    val obj = jsonArray.getJSONObject(i)
                    val map = HashMap<String, Any?>()
                    map["postId"] = obj.getInt("postId")
                    map["id"] = obj.getInt("id")
                    map["name"] = obj.getString("name")
                    map["email"] = obj.getString("email")
                    map["body"] = obj.getString("body")
                    list.add(map)
                }

                runOnUiThread {
                    result.success(list)
                }
            } catch (e: Exception) {
                runOnUiThread {
                    result.error("EXCEPTION", e.message, null)
                }
            }
        }.start()
    }
}
