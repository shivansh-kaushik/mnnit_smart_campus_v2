package io.carius.lars.ar_flutter_plugin

import android.app.Activity
import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/** ArFlutterPlugin */
class ArFlutterPlugin : FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler {

  private lateinit var channel: MethodChannel
  private var applicationContext: Context? = null
  private var activity: Activity? = null

  // Called when plugin is attached to FlutterEngine
  override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    applicationContext = binding.applicationContext

    // MethodChannel
    channel = MethodChannel(binding.binaryMessenger, "ar_flutter_plugin")
    channel.setMethodCallHandler(this)

    // Register AR PlatformView (pass current Activity later via provider)
    binding.platformViewRegistry.registerViewFactory(
      "io.carius.lars/ar_flutter_view",
      AndroidARViewFactory(binding.binaryMessenger) { activity }
    )
  }

  // Called when plugin is detached from FlutterEngine
  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }

  // Called when FlutterEngine is attached to an Activity
  override fun onAttachedToActivity(binding: ActivityPluginBinding) {
    activity = binding.activity
  }

  override fun onDetachedFromActivityForConfigChanges() {
    activity = null
  }

  override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
    activity = binding.activity
  }

  override fun onDetachedFromActivity() {
    activity = null
  }

  // Handle method calls from Flutter side
  override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
    when (call.method) {
      "getPlatformVersion" -> {
        result.success("Android ${android.os.Build.VERSION.RELEASE}")
      }
      else -> result.notImplemented()
    }
  }
}
