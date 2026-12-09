package io.github.angalonzo.grandpalauncher

import android.app.role.RoleManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.ContactsContract
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private var appChangesReceiver: BroadcastReceiver? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CONTACTS).setMethodCallHandler { call, result ->
            when (call.method) {
                "hasTelephoneFeature" -> result.success(hasTelephoneFeature())
                "launchContactsApp" -> openContactsApp()
                "launchDialerWithNumber" -> {
                    if (call.hasArgument("number")) {
                        val number = call.argument<String>("number")!!
                        openDialerWithNumber(number)
                    }
                }
                "startPhoneCall" -> {
                    if (call.hasArgument("number")) {
                        val number = call.argument<String>("number")!!
                        startPhoneCall(number)
                    }
                }
                else -> result.notImplemented()
            }
        }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_APP_CHANGES).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                    listenToAppChanges(events)
                }

                override fun onCancel(arguments: Any?) {
                    stopListeningToAppChanges()
                }
            }
        )

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CORE).setMethodCallHandler { call, result ->
            when (call.method) {
                "canSetDefaultLauncher" -> result.success(canSetDefaultLauncher())
                "setDefaultLauncher" -> setDefaultLauncher()
                else -> result.notImplemented()
            }
        }
    }

    /*
    ** Contacts & Phone
    */

    private fun hasTelephoneFeature(): Boolean {
        val pm = applicationContext.packageManager;
        return pm.hasSystemFeature(PackageManager.FEATURE_TELEPHONY);
    }

    // TODO: Fix Contacts App opening twice.
    private fun openContactsApp() {
        val intent = Intent(Intent.ACTION_VIEW, ContactsContract.Contacts.CONTENT_URI)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        if (intent != null) {
            startActivity(intent)
        }
    }

    private fun openDialerWithNumber(number: String) {
        val intent = Intent(Intent.ACTION_DIAL)
        intent.data = Uri.fromParts("tel", number, null)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        if (intent != null) {
            startActivity(intent)
        }
    }

    private fun startPhoneCall(number: String) {
        val intent = Intent(Intent.ACTION_CALL)
        intent.data = Uri.fromParts("tel", number, null)
        if (intent != null) {
            startActivity(intent)
        }
    }

    /*
    ** App changes (installed, removed or updated apps)
    */

    private fun listenToAppChanges(events: EventChannel.EventSink) {
        stopListeningToAppChanges()
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                events.success(intent?.data?.schemeSpecificPart)
            }
        }
        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_PACKAGE_ADDED)
            addAction(Intent.ACTION_PACKAGE_REMOVED)
            addAction(Intent.ACTION_PACKAGE_CHANGED)
            addAction(Intent.ACTION_PACKAGE_REPLACED)
            addDataScheme("package")
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            registerReceiver(receiver, filter)
        }
        appChangesReceiver = receiver
    }

    private fun stopListeningToAppChanges() {
        appChangesReceiver?.let { unregisterReceiver(it) }
        appChangesReceiver = null
    }

    override fun onDestroy() {
        stopListeningToAppChanges()
        super.onDestroy()
    }

    /*
    ** Core
    */

    private fun canSetDefaultLauncher(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val roleManager = getSystemService(RoleManager::class.java)
            val roleAvailable = roleManager.isRoleAvailable(RoleManager.ROLE_HOME)
            val roleHeld = roleManager.isRoleHeld(RoleManager.ROLE_HOME)
            roleAvailable && !roleHeld
        } else {
            false
        }
    }


    private fun setDefaultLauncher() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val roleManager = getSystemService(RoleManager::class.java)
            val roleHeld = roleManager.isRoleHeld(RoleManager.ROLE_HOME)
            if (!roleHeld) {
                val roleRequestIntent = roleManager.createRequestRoleIntent(RoleManager.ROLE_HOME)
                startActivityForResult(roleRequestIntent, DEFAULT_LAUNCHER_INTENT_REQUEST_CODE) // Creates new instance of main activity if successful
            }
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == DEFAULT_LAUNCHER_INTENT_REQUEST_CODE) {
            if (resultCode != RESULT_OK) {
                flutterEngine?.dartExecutor?.binaryMessenger?.let {
                    MethodChannel(it, CHANNEL_CORE).invokeMethod("setDefaultLauncherFailure", null)
                }
            }
        }
    }
}
