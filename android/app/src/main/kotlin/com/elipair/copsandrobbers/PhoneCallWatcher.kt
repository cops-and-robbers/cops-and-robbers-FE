package com.elipair.copsandrobbers

import android.content.Context
import android.media.AudioManager
import android.os.Build
import android.telephony.PhoneStateListener
import android.telephony.TelephonyManager
import android.util.Log
import io.flutter.plugin.common.MethodChannel

/**
 * 전화 통화 시작·종료를 Dart에 알린다 (#741).
 *
 * 통화는 무전 방 연결을 끊지 않고 마이크·스피커만 가져가서, 무전은 이 신호를 받아야 통화가 끝난 뒤
 * 방을 다시 잡는다. 전화 권한(READ_PHONE_STATE) 없이 볼 수 있는 값만 쓴다.
 */
class PhoneCallWatcher(context: Context, private val channel: MethodChannel) {

    private val appContext = context.applicationContext
    private var inCall = false
    private var stopWatching: (() -> Unit)? = null

    fun start() {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                // 12+ 는 통화 상태 콜백에 전화 권한이 필요해 오디오 모드로 본다.
                // 무전 자신은 MODE_IN_COMMUNICATION이라 겹치지 않는다 — 대신 다른 앱의 인터넷 통화는 못 가린다.
                val audio = appContext.getSystemService(Context.AUDIO_SERVICE) as AudioManager
                fun isCall(mode: Int) =
                    mode == AudioManager.MODE_IN_CALL || mode == AudioManager.MODE_RINGTONE
                val listener = AudioManager.OnModeChangedListener { mode -> report(isCall(mode)) }
                audio.addOnModeChangedListener(appContext.mainExecutor, listener)
                // 리스너는 지금 모드를 알려 주지 않는다 — 통화 중에 앱이 켜졌으면 그 통화의 종료를 놓치지 않게 맞춰 둔다
                inCall = isCall(audio.mode)
                stopWatching = { audio.removeOnModeChangedListener(listener) }
            } else {
                // 11 이하는 권한 없이 통화 상태를 받을 수 있다
                val telephony =
                    appContext.getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
                @Suppress("DEPRECATION")
                val listener = object : PhoneStateListener() {
                    @Deprecated("Deprecated in Java")
                    override fun onCallStateChanged(state: Int, phoneNumber: String?) {
                        report(state != TelephonyManager.CALL_STATE_IDLE)
                    }
                }
                @Suppress("DEPRECATION")
                telephony.listen(listener, PhoneStateListener.LISTEN_CALL_STATE)
                @Suppress("DEPRECATION")
                stopWatching = { telephony.listen(listener, PhoneStateListener.LISTEN_NONE) }
            }
        } catch (e: Exception) {
            // 못 듣는 기기에서는 예전처럼 통화 뒤 무전이 안 돌아올 뿐이다 — 앱은 살린다
            Log.w("PhoneCallWatcher", "통화 상태 감시 시작 실패", e)
        }
    }

    fun stop() {
        stopWatching?.invoke()
        stopWatching = null
    }

    private fun report(nowInCall: Boolean) {
        if (nowInCall == inCall) return
        inCall = nowInCall
        channel.invokeMethod("phoneCall", nowInCall)
    }
}
