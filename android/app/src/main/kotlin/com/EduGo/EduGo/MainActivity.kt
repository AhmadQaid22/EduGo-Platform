// MainActivity.kt
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.edugo.app/db_access"
    private lateinit var daoBridge: DaoBridge

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        daoBridge = DaoBridge(applicationContext)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getAllSubjects" -> {
                    CoroutineScope(Dispatchers.IO).launch {
                        try {
                            val subjects = daoBridge.getAllSyrianSubjects()
                            val subjectsMap = subjects.map { it.toMap() } // تحويل الكائنات إلى خرائط
                            result.success(subjectsMap)
                        } catch (e: Exception) {
                            result.error("DB_ERROR", e.localizedMessage, null)
                        }
                    }
                }
                // يمكنك إضافة دوال أخرى هنا...
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}