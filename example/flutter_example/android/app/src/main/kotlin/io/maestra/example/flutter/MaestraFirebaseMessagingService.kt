package io.maestra.example.flutter

import io.maestra.mobile_sdk.Maestra
import com.google.firebase.messaging.*
import io.maestra.maestra_firebase.MaestraFirebase
import android.util.Log
import com.google.firebase.messaging.RemoteMessage

class MaestraFirebaseMessagingService: FirebaseMessagingService() {
    override fun onNewToken(token: String) {
        Maestra.updatePushToken(applicationContext, token, MaestraFirebase)
        super.onNewToken(token)
    }

    override fun onMessageReceived(remoteMessage: RemoteMessage) {
        super.onMessageReceived(remoteMessage)
        val channelId = "default_channel_id"
        val channelName = "default_channel_name"
        val channelDescription = "default_channel_description"
        val pushSmallIcon = android.R.drawable.ic_dialog_info


        val messageWasHandled = Maestra.handleRemoteMessage(
            context = applicationContext,
            message = remoteMessage,
            activities = mapOf(),
            channelId = channelId,
            channelName = channelName,
            pushSmallIcon = pushSmallIcon,
            defaultActivity = MainActivity::class.java,
            channelDescription = channelDescription
        )
        val isMaestraPush = MaestraFirebase.isMaestraPush(remoteMessage = remoteMessage)

        // Method for getting info from Maestra push
        val maestraMessage = MaestraFirebase.convertToMaestraRemoteMessage(remoteMessage = remoteMessage)
        // If you want to save the notification you can call your save function from here.
        maestraMessage?.let {
            val app = applicationContext as MainApplication
            app.saveNotification(it)
        }
        if (!messageWasHandled) {
            //If the push notification was not from Maestra or it contains incorrect data, then you can write a fallback to process it
        }
    }

}