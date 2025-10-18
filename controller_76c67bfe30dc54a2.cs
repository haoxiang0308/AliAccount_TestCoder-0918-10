using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        // GET: api/Sample
        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from Sample Controller",
                Timestamp = DateTime.UtcNow,
                Status = "Active"
            };

            return Ok(sampleData);
        }

        // GET: api/Sample/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleItem = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"This is sample item {id}"
            };

            return Ok(sampleItem);
        }

        // POST: api/Sample
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            if (value == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            _logger.LogInformation("Creating new sample item");

            // In a real application, you would save to a database here
            var response = new
            {
                Success = true,
                Message = "Sample item created successfully",
                CreatedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = 999 }, response);
        }

        // PUT: api/Sample/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            if (id <= 0 || value == null)
            {
                return BadRequest("Invalid ID or request body");
            }

            _logger.LogInformation($"Updating sample item with ID {id}");

            // In a real application, you would update the database here
            var response = new
            {
                Success = true,
                Message = $"Sample item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };

            return Ok(response);
        }

        // DELETE: api/Sample/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            _logger.LogInformation($"Deleting sample item with ID {id}");

            // In a real application, you would delete from the database here
            var response = new
            {
                Success = true,
                Message = $"Sample item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };

            return Ok(response);
        }
    }
}