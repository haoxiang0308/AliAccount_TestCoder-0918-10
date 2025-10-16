import java.io.File
import java.util.*

// 定义一个数据类来保存网络响应信息
data class NetworkResponse(
    val url: String,
    val responseCode: Int,
    val responseBody: String
)

// 模拟网络请求的函数
fun performNetworkRequest(url: String): NetworkResponse {
    // 模拟响应
    val responseCode = 200
    val responseBody = "Response from $url"
    return NetworkResponse(url, responseCode, responseBody)
}

fun main() {
    // 执行网络请求
    val url = "https://httpbin.org/get"
    val networkResponse = performNetworkRequest(url)

    // 生成随机文件名
    val randomFileName = "network_response_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)

    // 将响应信息写入文件
    file.writeText(
        """
        |// 网络请求响应信息
        |val url = "${networkResponse.url}"
        |val responseCode = ${networkResponse.responseCode}
        |val responseBody = "${networkResponse.responseBody}"
        |
        |fun main() {
        |    println("URL: $url")
        |    println("Response Code: $responseCode")
        |    println("Response Body: $responseBody")
        |}
        """.trimMargin()
    )

    println("网络请求响应已保存到文件: $randomFileName")
}