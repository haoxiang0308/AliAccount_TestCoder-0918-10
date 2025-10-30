import java.io.File
import java.util.*

// 模拟网络请求的函数（没有协程版本）
fun fetchDataFromNetwork(): String {
    // 模拟网络延迟
    Thread.sleep(1000)
    // 返回模拟的网络响应数据
    return """
        {
            "message": "Hello from network request!",
            "timestamp": "${System.currentTimeMillis()}",
            "data": {
                "userId": 123,
                "status": "success",
                "items": ["item1", "item2", "item3"]
            }
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(characters[random.nextInt(characters.length)])
    }
    
    return "${fileName}.kt"
}

// 主函数
fun main() {
    try {
        println("发起网络请求...")
        val networkResponse = fetchDataFromNetwork()
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 创建包含网络响应的Kotlin代码
        val fileContent = """
            // 从网络请求保存的数据 - ${Date()}
            
            fun getNetworkData(): String {
                return ${networkResponse.replace("\n", "\\n").replace("\"", "\\\"")}
            }
            
            fun main() {
                println("网络请求结果:")
                println(getNetworkData())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val file = File(randomFileName)
        file.writeText(fileContent)
        
        println("网络请求完成，数据已保存到: $randomFileName")
        println("文件内容:")
        println(fileContent)
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}