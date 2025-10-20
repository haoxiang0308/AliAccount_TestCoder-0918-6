import java.io.FileWriter;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Random;

public class JavaNetworkRequest {
    
    public static String fetchNetworkData() throws Exception {
        HttpClient client = HttpClient.newHttpClient();
        HttpRequest request = HttpRequest.newBuilder()
            .uri(URI.create("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(20))
            .header("User-Agent", "Kotlin-Coroutine-Simulation")
            .GET()
            .build();
        
        HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
        return response.body();
    }
    
    public static String generateRandomFileName() {
        String characters = "abcdefghijklmnopqrstuvwxyz";
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        
        for (int i = 0; i < 8; i++) {
            sb.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        return sb.toString() + "_network_response.kt";
    }
    
    public static void main(String[] args) {
        try {
            System.out.println("发起网络请求...");
            
            // 获取网络数据
            String networkData = fetchNetworkData();
            
            // 生成随机文件名
            String randomFileName = generateRandomFileName();
            String filePath = "/workspace/" + randomFileName;
            
            // 创建Kotlin文件内容
            String ktContent = String.format(
                "// 随机生成的网络请求响应文件\n" +
                "// 生成时间: %s\n\n" +
                "val networkResponse = \"\"\"%s\"\"\"\n\n" +
                "fun printResponse() {\n" +
                "    println(\"网络响应数据:\")\n" +
                "    println(networkResponse)\n" +
                "}\n\n" +
                "// 调用示例\n" +
                "fun main() {\n" +
                "    printResponse()\n" +
                "}",
                java.time.LocalDateTime.now(),
                networkData
            );
            
            // 将数据保存到文件
            try (FileWriter writer = new FileWriter(filePath)) {
                writer.write(ktContent);
            }
            
            System.out.println("网络请求完成，数据已保存到: " + filePath);
            System.out.println("文件内容:");
            System.out.println(ktContent);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}