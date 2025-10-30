import java.io.File
import java.net.URL
import java.net.HttpURLConnection
import kotlin.random.Random
import kotlinx.coroutines.*

// 使用协程发起网络请求
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        println("正在发起网络请求...")
        try {
            // 使用测试API
            val url = URL("https://httpbin.org/get")
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            val message = if (responseCode == HttpURLConnection.HTTP_OK) {
                "网络请求成功，状态码: $responseCode"
            } else {
                "网络请求失败，状态码: $responseCode"
            }
            
            println(message)
            message
        } catch (e: Exception) {
            val errorMessage = "网络请求异常: ${e.message}"
            println(errorMessage)
            errorMessage
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val timestamp = System.currentTimeMillis()
    val randomNum = Random.nextInt(10000)
    return "NetworkResult_${timestamp}_$randomNum.kt"
}

// 主函数
fun main() = runBlocking {
    // 发起网络请求
    val result = makeNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 准备要写入文件的内容
    val fileContent = """
        // 由Kotlin协程网络请求生成的文件
        // 生成时间: ${java.util.Date()}
        // 网络请求结果: $result
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("从文件获取网络请求结果:")
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 将结果保存到随机命名的.kt文件中
    File(filePath).writeText(fileContent)
    
    println("网络请求完成，结果已保存到: $filePath")
    println("\n生成的文件内容:")
    println(fileContent)
}