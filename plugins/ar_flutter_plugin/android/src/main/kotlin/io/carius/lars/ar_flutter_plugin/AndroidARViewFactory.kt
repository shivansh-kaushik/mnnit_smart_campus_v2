package io.carius.lars.ar_flutter_plugin

import android.app.Activity
import android.content.Context
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

/**
 * Factory that creates AndroidARView instances in the v2 embedding.
 *
 * Instead of holding a fixed Activity reference, it pulls the current one
 * from a provider lambda supplied by the plugin (ArFlutterPlugin).
 */
class AndroidARViewFactory(
    private val messenger: BinaryMessenger,
    private val activityProvider: () -> Activity?
) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {

    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val creationParams = args as? Map<String?, Any?>?

        val activity = activityProvider()
            ?: throw IllegalStateException("Activity is null when creating AndroidARView. Ensure plugin is attached to activity.")

        return AndroidARView(activity, context, messenger, viewId, creationParams)
    }
}
