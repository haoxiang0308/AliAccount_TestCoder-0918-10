import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun performGetRequest(url: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        try {
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000 // 5秒超时
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                val reader = BufferedReader(InputStreamReader(inputStream))
                val response = StringBuilder()
                
                reader.use { it ->
                    var line: String?
                    while (it.readLine().also { line = it } != null) {
                        response.append(line)
                    }
                }
                
                response.toString()
            } else {
                throw Exception("HTTP请求失败，状态码: $responseCode")
            }
        } finally {
            connection.disconnect()
        }
    }
    
    /**
     * 使用协程发起多个并发请求
     */
    suspend fun performMultipleRequests(urls: List<String>) {
        val deferredList = urls.map { url ->
            async { 
                try {
                    val result = performGetRequest(url)
                    println("从 $url 获取到数据: ${result.take(100)}...") // 只打印前100个字符
                } catch (e: Exception) {
                    println("请求 $url 失败: ${e.message}")
                }
            }
        }
        
        // 等待所有请求完成
        deferredList.awaitAll()
    }
}

/**
 * 主函数演示协程网络请求
 */
fun main() = runBlocking {
    val networkRequest = NetworkRequestWithCoroutines()
    
    // 单个请求示例
    println("发起单个网络请求...")
    try {
        val result = networkRequest.performGetRequest("https://httpbin.org/get")
        println("请求成功，响应长度: ${result.length} 字符")
    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    }
    
    // 并发请求示例
    println("\n发起多个并发网络请求...")
    val urls = listOf(
        "https://httpbin.org/get",
        "https://httpbin.org/uuid",
        "https://httpbin.org/ip"
    )
    
    networkRequest.performMultipleRequests(urls)
    
    println("\n所有请求完成!")
}