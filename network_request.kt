import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用协程发起真实网络请求的函数
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    try {
        // 创建HttpClient
        val client = HttpClient.newHttpClient()
        
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI.create("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(10))
            .header("Accept", "application/json")
            .GET()
            .build()
        
        // 发送请求并获取响应
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        
        response.body()
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "network_result_${random.nextInt(10000)}.kt"
    return fileName
}

// 保存数据到文件的函数
fun saveToFile(content: String, fileName: String) {
    val file = File("/workspace/$fileName")
    file.writeText(content)
    println("Data saved to ${file.absolutePath}")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val networkResult = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 保存到随机命名的.kt文件
    saveToFile(networkResult, randomFileName)
    
    println("网络请求完成，结果已保存到 $randomFileName")
}