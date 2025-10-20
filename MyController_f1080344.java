import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class MyController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "Sample data from Spring Boot REST API";
    }

    public static void main(String[] args) {
        SpringApplication.run(MyController.class, args);
    }
}