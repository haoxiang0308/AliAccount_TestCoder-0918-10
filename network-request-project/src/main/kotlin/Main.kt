import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.io.path.createTempFile

val client = HttpClient()

suspend fun makeNetworkRequest(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/json")
        response.bodyAsText()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

fun saveToFile(content: String): String {
    // 生成随机命名的.kt文件
    val randomFileName = "output_${(100000..999999).random()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("Content saved to: $file.absolutePath")
    return file.absolutePath
}

fun main() = runBlocking {
    println("Making network request...")
    val result = makeNetworkRequest()
    
    println("Response received. Saving to random .kt file...")
    val filePath = saveToFile(result)
    
    println("Done! File saved at: $filePath")
    
    // 关闭HTTP客户端
    client.close()
}