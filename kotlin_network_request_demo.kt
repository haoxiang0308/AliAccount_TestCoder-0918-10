/*
 * Kotlin协程网络请求示例
 * 这个示例展示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中
 */

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.random.Random

class NetworkRequestHandler {
    private val client = HttpClient()

    /**
     * 使用Kotlin协程发起网络请求
     */
    suspend fun fetchDataFromApi(url: String): String {
        return try {
            val response = client.get(url)
            response.bodyAsText()
        } catch (e: Exception) {
            "Error occurred: ${e.message}"
        }
    }

    /**
     * 将内容保存到随机命名的.kt文件
     */
    fun saveToRandomKtFile(content: String): String {
        // 生成随机文件名
        val randomFileName = "response_${System.currentTimeMillis()}_${100000 + Random.nextInt(900000)}.kt"
        val file = File(randomFileName)
        
        // 写入内容
        file.writeText(content)
        
        println("Data saved to file: ${file.absolutePath}")
        return file.absolutePath
    }

    /**
     * 关闭HTTP客户端
     */
    fun closeClient() {
        client.close()
    }
}

/**
 * 主函数演示协程网络请求和文件保存
 */
suspend fun main() {
    println("Starting Kotlin coroutine network request demo...")
    
    val handler = NetworkRequestHandler()
    
    try {
        // 发起网络请求
        println("Making network request...")
        val apiUrl = "https://httpbin.org/json"  // 示例API
        val response = handler.fetchDataFromApi(apiUrl)
        
        println("Response received, saving to random .kt file...")
        
        // 保存到随机命名的.kt文件
        val filePath = handler.saveToRandomKtFile(response)
        
        println("Successfully saved response to: $filePath")
    } catch (e: Exception) {
        println("An error occurred: ${e.message}")
    } finally {
        handler.closeClient()
    }
    
    println("Demo completed!")
}