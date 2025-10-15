package com.example

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return "网络请求结果: ${Date()}"
}

// 主函数演示协程网络请求
suspend fun main() {
    println("开始网络请求...")
    
    try {
        val result = withTimeout(5000) { // 设置5秒超时
            fetchNetworkData()
        }
        
        println("请求完成: $result")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${System.currentTimeMillis()}_${kotlin.random.Random.nextInt(1000)}.kt"
        
        // 创建包含请求结果的Kotlin代码
        val fileContent = """
            // 随机生成的Kotlin文件
            // 生成时间: ${Date()}
            
            fun getNetworkResult(): String {
                return "$result"
            }
            
            fun main() {
                println("从网络获取的数据: \${getNetworkResult()}")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val file = File(randomFileName)
        file.writeText(fileContent)
        
        println("已将结果保存到文件: $randomFileName")
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时")
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}