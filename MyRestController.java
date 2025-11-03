import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@SpringBootApplication
@RestController
public class MyRestController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }

    @GetMapping("/api/data")
    public String getData() {
        return "{\"message\": \"This is sample data from the REST API\"}";
    }

    public static void main(String[] args) {
        SpringApplication.run(MyRestController.class, args);
    }
}