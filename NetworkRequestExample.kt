import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${kotlin.random.Random.nextInt(1000, 9999)}
            }
        }
        """.trimIndent()
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = UUID.randomUUID()
    return "${random.toString()}.$extension"
}

// 保存数据到随机命名的.kt文件
suspend fun saveDataToRandomKtFile(data: String) {
    withContext(Dispatchers.IO) {
        val randomFileName = generateRandomFileName("kt")
        val file = File(randomFileName)
        
        // 写入Kotlin代码模板，包含获取的数据
        file.writeText("""
            // Generated at ${Date()}
            // Network request result:
            
            object NetworkResponse {
                const val RESPONSE_DATA = ${"\"\"\"$data\"\"\""}
            }
            
            fun main() {
                println("Network response saved to this file:")
                println(NetworkResponse.RESPONSE_DATA)
            }
        """.trimIndent())
        
        println("Data saved to: $randomFileName")
    }
}

fun main() = runBlocking {
    println("Starting network request...")
    
    try {
        // 发起网络请求
        val networkData = fetchNetworkData()
        println("Network request completed.")
        println("Response: $networkData")
        
        // 保存到随机命名的.kt文件
        saveDataToRandomKtFile(networkData)
        
        println("Process completed successfully!")
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
        e.printStackTrace()
    }
}