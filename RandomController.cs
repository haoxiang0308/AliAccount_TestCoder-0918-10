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
                Id = Guid.NewGuid(), 
                Name = "Random Item", 
                CreatedAt = DateTime.UtcNow,
                Value = new Random().Next(1, 100)
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                CreatedAt = DateTime.UtcNow,
                Value = new Random().Next(1, 100)
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomItem item)
        {
            if (item == null)
                return BadRequest("Item cannot be null");

            var result = new { 
                Id = Guid.NewGuid(),
                Name = item.Name,
                Value = new Random().Next(1, 100),
                CreatedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        public class RandomItem
        {
            public string Name { get; set; }
        }
    }
}