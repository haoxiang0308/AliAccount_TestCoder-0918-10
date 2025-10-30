import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class NetworkRequestDemo {
    
    public static void main(String[] args) {
        try {
            System.out.println("发起网络请求模拟...");
            
            // 模拟网络延迟
            Thread.sleep(1000);
            
            // 模拟网络响应数据
            String networkResponse = "{\n" +
                    "    \"message\": \"Hello from network request!\",\n" +
                    "    \"timestamp\": \"" + System.currentTimeMillis() + "\",\n" +
                    "    \"data\": {\n" +
                    "        \"userId\": 123,\n" +
                    "        \"status\": \"success\",\n" +
                    "        \"items\": [\"item1\", \"item2\", \"item3\"]\n" +
                    "    }\n" +
                    "}";
            
            // 生成随机文件名
            String randomFileName = generateRandomFileName();
            
            // 创建包含网络响应的Kotlin代码
            String fileContent = "// 从网络请求保存的数据 - " + new java.util.Date() + "\n\n" +
                    "fun getNetworkData(): String {\n" +
                    "    return " + networkResponse.replace("\"", "\\\"").replace("\n", "\\n") + "\n" +
                    "}\n\n" +
                    "fun main() {\n" +
                    "    println(\"网络请求结果:\")\n" +
                    "    println(getNetworkData())\n" +
                    "}";
            
            // 保存到随机命名的.kt文件
            File file = new File(randomFileName);
            FileWriter writer = new FileWriter(file);
            writer.write(fileContent);
            writer.close();
            
            System.out.println("网络请求完成，数据已保存到: " + randomFileName);
            System.out.println("文件内容:");
            System.out.println(fileContent);
            
        } catch (InterruptedException | IOException e) {
            System.out.println("发生错误: " + e.getMessage());
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        return fileName.toString() + ".kt";
    }
}