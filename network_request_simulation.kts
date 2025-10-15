import kotlin.random.Random
import java.io.File
import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    // 模拟协程中的网络请求延迟
    delay(1000)
    
    // 返回模拟的API响应
    return """{
    "message": "Hello from simulated network request!",
    "timestamp": "${System.currentTimeMillis()}",
    "data": {
        "userId": ${Random.nextInt(10000, 99999)},
        "status": "success",
        "details": "This is a simulated response from an API call using Kotlin coroutines."
    }
}"""
}

// 保存到随机命名的.kt文件
fun saveToFile(content: String): String {
    val randomFileName = "network_response_${100000 + Random.nextInt(900000)}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: ${file.absolutePath}")
    return file.absolutePath
}

// 主函数
suspend fun main() {
    println("Making network request using Kotlin coroutines...")
    val result = makeNetworkRequest()
    
    println("Response received. Saving to random .kt file...")
    val filePath = saveToFile(result)
    
    println("Done! File saved at: $filePath")
}

// 启动协程来运行主函数
runBlocking {
    main()
}