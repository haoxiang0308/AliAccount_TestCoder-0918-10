using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                id = new Random().Next(1, 100), 
                name = "Random Item",
                timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                id = id, 
                name = $"Random Item {id}",
                timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("Post method called with value: {@Value}", value);
            return Ok(new { message = "Random item created successfully", value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation("Put method called for id: {Id} with value: {@Value}", id, value);
            return Ok(new { message = $"Random item {id} updated successfully", value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("Delete method called for id: {Id}", id);
            return Ok(new { message = $"Random item {id} deleted successfully" });
        }
    }
}