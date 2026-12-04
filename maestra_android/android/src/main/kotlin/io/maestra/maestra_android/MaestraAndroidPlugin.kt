package io.maestra.maestra_android

import android.app.Activity
import android.content.Intent
import android.os.Handler
import android.os.Looper
import androidx.annotation.NonNull
import io.maestra.mobile_sdk.Maestra
import io.maestra.mobile_sdk.MaestraConfiguration
import io.maestra.mobile_sdk.inapp.presentation.InAppCallback
import io.maestra.mobile_sdk.inapp.presentation.callbacks.*
import io.maestra.mobile_sdk.logger.Level
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.PluginRegistry.NewIntentListener
import org.json.JSONObject
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicReference

/** MaestraAndroidPlugin */
class MaestraAndroidPlugin : FlutterPlugin, MethodCallHandler, ActivityAware, NewIntentListener {
    private lateinit var context: Activity
    private var binding: ActivityPluginBinding? = null
    private val deviceUuidSubscriptions = mutableListOf<String>()
    private val tokenSubscriptions = mutableListOf<String>()
    private lateinit var channel: MethodChannel
    private lateinit var embeddedBlocks: EmbeddedBlockPluginChannel

    inner class InAppCallbackImpl : InAppCallback {
        override fun onInAppClick(id: String, redirectUrl: String, payload: String) {
            Handler(Looper.getMainLooper()).post {
                channel.invokeMethod("onInAppClick", listOf(id, redirectUrl, payload))
            }
        }

        override fun onInAppDismissed(id: String) {
            Handler(Looper.getMainLooper()).post {
                channel.invokeMethod("onInAppDismissed", id)
            }
        }
    }

    companion object {
        private const val FIREBASE_TOKEN_KEY = "FCM"

        @Deprecated(
            "Push clicks are processed inside the library now. This method will be removed in future release." +
                    " Please abort changes you make following points 3.3 and 5 of Maestra API intructions",
            level = DeprecationLevel.WARNING
        )
        fun pushClicked(link: String, payload: String) {
        }
    }

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "maestra.io/flutter-sdk")
        channel.setMethodCallHandler(this)
        flutterPluginBinding.platformViewRegistry.registerViewFactory(
            EMBEDDED_BLOCK_VIEW_TYPE,
            EmbeddedBlockPlatformViewFactory(flutterPluginBinding.binaryMessenger),
        )
        embeddedBlocks = EmbeddedBlockPluginChannel(
            flutterPluginBinding.applicationContext,
            flutterPluginBinding.binaryMessenger,
        )
        embeddedBlocks.attach()
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getSdkVersion" -> {
                result.success(Maestra.getSdkVersion())
            }
            "init" -> {
                if (call.arguments is HashMap<*, *>) {
                    val args = call.arguments as HashMap<*, *>
                    val domain: String = args["domain"] as String
                    val endpointId: String = args["endpointAndroid"] as String
                    val previousDeviceUuid: String = args["previousDeviceUUID"] as String
                    val previousInstallId: String = args["previousInstallationId"] as String
                    val subscribeIfCreated: Boolean = args["subscribeCustomerIfCreated"] as Boolean
                    val shouldCreateCustomer: Boolean = args["shouldCreateCustomer"] as Boolean
                    val operationsDomainArg: String = args["operationsDomain"] as? String ?: ""
                    val config = MaestraConfiguration.Builder(context.applicationContext, domain, endpointId)
                        .setPreviousDeviceUuid(previousDeviceUuid)
                        .setPreviousInstallationId(previousInstallId)
                        .subscribeCustomerIfCreated(subscribeIfCreated)
                        .shouldCreateCustomer(shouldCreateCustomer)
                        .operationsDomain(operationsDomainArg)
                        .apply {
                            (args["shouldIncludeVersionCode"] as? Boolean)
                                ?.let { shouldIncludeVersionCode(it) }
                            (args["disableTrackingIds"] as? Boolean)
                                ?.let { disableTrackingIds(it) }
                        }
                        .build()
                    Maestra.init(activity = context, config, listOf())
                    result.success("initialized")
                } else {
                    result.error("-1", "Initialization error", "Wrong argument type")
                }
            }
            "getDeviceUUID" -> {
                val subscriptionRef = AtomicReference<String?>(null)
                val isResultSent = AtomicBoolean(false)

                val subscriptionId = Maestra.subscribeDeviceUuid { uuid ->
                    if (isResultSent.compareAndSet(false, true)) {
                        result.success(uuid)

                        val id = subscriptionRef.get()
                        if (id != null) {
                            Maestra.disposeDeviceUuidSubscription(id)
                            deviceUuidSubscriptions.remove(id)
                        }
                    }
                }
                
                subscriptionRef.set(subscriptionId)
                deviceUuidSubscriptions.add(subscriptionId)

                // If callback was synchronous, unsubscribe immediately
                if (isResultSent.get()) {
                    Maestra.disposeDeviceUuidSubscription(subscriptionId)
                    deviceUuidSubscriptions.remove(subscriptionId)
                }
            }
            "getToken" -> {
                val subscriptionRef = AtomicReference<String?>(null)
                val isResultSent = AtomicBoolean(false)

                val subscriptionId = Maestra.subscribePushToken { token ->
                    if (isResultSent.compareAndSet(false, true)) {
                        result.success(token)
                        
                        val id = subscriptionRef.get()
                        if (id != null) {
                            Maestra.disposePushTokenSubscription(id)
                            tokenSubscriptions.remove(id)
                        }
                    }
                }
                
                subscriptionRef.set(subscriptionId)
                tokenSubscriptions.add(subscriptionId)

                if (isResultSent.get()) {
                    Maestra.disposePushTokenSubscription(subscriptionId)
                    tokenSubscriptions.remove(subscriptionId)
                }
            }
            "getTokens" -> {
                val subscriptionRef = AtomicReference<String?>(null)
                val isResultSent = AtomicBoolean(false)

                val subscriptionId = Maestra.subscribePushTokens { tokens ->
                    if (isResultSent.compareAndSet(false, true)) {
                        result.success(firebaseTokenOnly(tokens))
                        
                        val id = subscriptionRef.get()
                        if (id != null) {
                            Maestra.disposePushTokenSubscription(id)
                            tokenSubscriptions.remove(id)
                        }
                    }
                }
                
                subscriptionRef.set(subscriptionId)
                tokenSubscriptions.add(subscriptionId)

                if (isResultSent.get()) {
                    Maestra.disposePushTokenSubscription(subscriptionId)
                    tokenSubscriptions.remove(subscriptionId)
                }
            }
            "executeAsyncOperation" -> {
                if (call.arguments is List<*>) {
                    val args = call.arguments as List<*>
                    Maestra.executeAsyncOperation(context.applicationContext, args[0] as String, args[1] as String)
                    result.success("executed")
                }
            }
            "executeSyncOperation" -> {
                if (call.arguments is List<*>) {
                    val args = call.arguments as List<*>
                    Maestra.executeSyncOperation(
                        context.applicationContext,
                        args[0] as String,
                        args[1] as String,
                        { response ->
                            result.success(response)
                        },
                        { error ->
                            result.error(
                                error.statusCode.toString(),
                                error.toJson(),
                                null
                            )
                        })
                }
            }
            "setLogLevel" -> {
                if (call.arguments is Int) {
                    val logIndex: Int = call.arguments as Int
                    val logLevel : Level = Level.values()[logIndex]
                    Maestra.setLogLevel(logLevel)
                    result.success(0)
                } else {
                     result.error("-1", "Initialization error", "Wrong argument type")
                }
            }
            "registerInAppCallbacks" -> {
                if (call.arguments is List<*>) {
                    val args = call.arguments as List<*>
                    val callbacks = args.filterIsInstance<String>()
                        .mapNotNull { type ->
                            when (type) {
                                "UrlInAppCallback" -> UrlInAppCallback()
                                "EmptyInAppCallback" -> EmptyInAppCallback()
                                "CopyPayloadInAppCallback" -> CopyPayloadInAppCallback()
                                "CustomInAppCallback" -> InAppCallbackImpl()
                                else -> null
                            }
                        }
                    if (callbacks.isNotEmpty()) {
                        Maestra.registerInAppCallback(ComposableInAppCallback(callbacks))
                    }
                }
            }

            "refreshNotificationPermissionStatus" -> {
                Maestra.updateNotificationPermissionStatus(context = context)
            }

            "writeNativeLog" -> {
                if (call.arguments is List<*>) {
                    val args = call.arguments as List<*>
                    if (args.size < 2) {
                        result.error("-1", "error", "Wrong argument count")
                    }
                    try {
                        val message: String? = args[0] as String
                        val logIndex: Int = args[1] as Int
                        val logLevel: Level = Level.values()[logIndex]
                        Maestra.writeLog(message!!, logLevel)
                        result.success(0)
                    }
                    catch (e: Exception)
                    {
                        result.error("-1", "error", "Exception occurred: ${e.message}")
                    }
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    // Android push is Firebase only; drop tokens a previous install may have left for other providers.
    private fun firebaseTokenOnly(tokens: String?): String? {
        if (tokens.isNullOrEmpty()) {
            return tokens
        }
        return runCatching {
            val firebaseOnly = JSONObject()
            JSONObject(tokens).optString(FIREBASE_TOKEN_KEY, "").takeIf { it.isNotEmpty() }?.let {
                firebaseOnly.put(FIREBASE_TOKEN_KEY, it)
            }
            firebaseOnly.toString()
        }.getOrDefault(tokens)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        embeddedBlocks.detach()
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        context = binding.activity
        this.binding = binding
        binding.addOnNewIntentListener(this)
        handleIntent(binding.activity.intent)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        binding?.removeOnNewIntentListener(this)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        this.binding = binding
        binding.addOnNewIntentListener(this)
    }

    override fun onDetachedFromActivity() {
        binding?.removeOnNewIntentListener(this)
    }

    private fun handleIntent(intent: Intent) {
        intent.let {
            val uniqueKey = intent.getStringExtra(PUSH_UNIQUE_KEY_EXTRA)
            if (uniqueKey != null) {
                Maestra.onPushClicked(context.applicationContext, it)
                Maestra.onNewIntent(intent)
                val link = Maestra.getUrlFromPushIntent(intent) ?: ""
                val payload = Maestra.getPayloadFromPushIntent(intent) ?: ""
                Handler(Looper.getMainLooper()).post {
                    channel.invokeMethod("pushClicked", listOf(link, payload))
                }
            }
        }
    }

    override fun onNewIntent(intent: Intent): Boolean {
        if (intent.getStringExtra(PUSH_UNIQUE_KEY_EXTRA) == null) {
            Maestra.onNewIntent(intent)
        } else {
            handleIntent(intent)
        }
        return false
    }
}

private const val PUSH_UNIQUE_KEY_EXTRA = "uniq_push_key"
