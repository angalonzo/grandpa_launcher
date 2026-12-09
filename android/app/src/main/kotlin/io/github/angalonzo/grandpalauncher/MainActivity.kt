package io.github.angalonzo.grandpalauncher

import android.app.role.RoleManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.AlarmClock
import android.provider.ContactsContract
import android.provider.MediaStore
import android.provider.Settings
import android.provider.Telephony
import android.telecom.TelecomManager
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
                "getAppRoles" -> result.success(getAppRoles())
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
    ** Back navigation
    **
    ** A home app must never close itself: when it does, Android shows the
    ** wallpaper for a moment and then starts the launcher again.
    */

    // Always let Flutter decide what back does, so it can stay on the home page.
    override fun setFrameworkHandlesBack(frameworkHandlesBack: Boolean) {
        super.setFrameworkHandlesBack(true)
    }

    // Flutter asks to close the activity when back is pressed on the home page: ignore it.
    override fun popSystemNavigator(): Boolean = true

    /*
    ** App roles: which installed app is the phone, messages, camera, etc.
    */

    private fun getAppRoles(): Map<String, String> {
        val roles = mutableMapOf<String, String>()

        fun put(role: String, packageName: String?) {
            if (packageName != null && packageName != "android" &&
                packageManager.getLaunchIntentForPackage(packageName) != null) {
                roles.putIfAbsent(role, packageName)
            }
        }

        fun category(category: String) =
            Intent.makeMainSelectorActivity(Intent.ACTION_MAIN, category)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            put("phone", getSystemService(TelecomManager::class.java)?.defaultDialerPackage)
        }
        put("phone", resolvePackage(Intent(Intent.ACTION_DIAL)))
        put("messages", Telephony.Sms.getDefaultSmsPackage(this))
        put("messages", resolvePackage(category(Intent.CATEGORY_APP_MESSAGING)))
        put("camera", resolvePackage(Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA)))
        put("gallery", resolvePackage(category(Intent.CATEGORY_APP_GALLERY)))
        put("contacts", resolvePackage(category(Intent.CATEGORY_APP_CONTACTS)))
        put("browser", resolvePackage(category(Intent.CATEGORY_APP_BROWSER)))
        put("calendar", resolvePackage(category(Intent.CATEGORY_APP_CALENDAR)))
        put("email", resolvePackage(category(Intent.CATEGORY_APP_EMAIL)))
        put("maps", resolvePackage(category(Intent.CATEGORY_APP_MAPS)))
        put("music", resolvePackage(category(Intent.CATEGORY_APP_MUSIC)))
        put("calculator", resolvePackage(category(Intent.CATEGORY_APP_CALCULATOR)))
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            put("files", resolvePackage(category(Intent.CATEGORY_APP_FILES)))
        }
        put("clock", resolvePackage(Intent(AlarmClock.ACTION_SHOW_ALARMS)))
        put("settings", resolvePackage(Intent(Settings.ACTION_SETTINGS)))
        return roles
    }

    @Suppress("DEPRECATION")
    private fun resolvePackage(intent: Intent): String? {
        val default = packageManager.resolveActivity(intent, PackageManager.MATCH_DEFAULT_ONLY)
            ?.activityInfo?.packageName
        if (default != null && default != "android") return default
        // No default chosen yet: take the first app that can handle it.
        return packageManager.queryIntentActivities(intent, 0)
            .firstOrNull()?.activityInfo?.packageName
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
