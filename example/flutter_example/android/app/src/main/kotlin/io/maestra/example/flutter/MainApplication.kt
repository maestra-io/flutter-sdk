package io.maestra.example.flutter

import android.app.Application
import android.content.Context
import android.util.Log
import io.maestra.mobile_sdk.Maestra
import io.maestra.maestra_firebase.MaestraFirebase
import io.maestra.mobile_sdk.pushes.MaestraRemoteMessage
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import android.os.Handler
import android.os.Looper
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken

class MainApplication : Application() {

    var events: EventChannel.EventSink? = null
    private val gson = Gson()
    override fun onCreate() {
        super.onCreate()
        Maestra.initPushServices(applicationContext, listOf(MaestraFirebase))
    }

    fun setupEventChannel(flutterEngine: FlutterEngine) {
        val eventChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "io.maestra.example.flutter.notifications"
        )
        eventChannel.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                this@MainApplication.events = events
            }

            override fun onCancel(arguments: Any?) {
                this@MainApplication.events = null
            }
        })
    }

    fun notifyFlutterNewData() {
        Handler(Looper.getMainLooper()).post {
            events?.success("newNotification")
        }
    }

    // We use sharedPreference to save push data for example purposes only. Don't use this solution for yourself
    fun saveNotification(message: MaestraRemoteMessage) {
        val sharedPreferences =
            getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        val editor = sharedPreferences.edit()
        val notificationsJson = sharedPreferences.getString("flutter.notifications", "[]")
        val type = object : TypeToken<MutableList<String>>() {}.type
        val notifications: MutableList<String> = gson.fromJson(notificationsJson, type)
        notifications.add(gson.toJson(message))
        editor.putString("flutter.notifications", gson.toJson(notifications))
        editor.commit()
        notifyFlutterNewData()
    }
}
