// 从网络请求保存的数据 - Thu Oct 30 15:55:22 UTC 2025

fun getNetworkData(): String {
    return {\n    \"message\": \"Hello from network request!\",\n    \"timestamp\": \"1761839722181\",\n    \"data\": {\n        \"userId\": 123,\n        \"status\": \"success\",\n        \"items\": [\"item1\", \"item2\", \"item3\"]\n    }\n}
}

fun main() {
    println("网络请求结果:")
    println(getNetworkData())
}