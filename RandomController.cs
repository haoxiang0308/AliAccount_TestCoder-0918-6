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
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                CreatedAt = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null.");
            }

            // In a real application, you would process the data here
            _logger.LogInformation("Received POST request with data");

            return Ok(new { message = "Data received successfully", timestamp = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            if (data == null)
            {
                return BadRequest("Data cannot be null.");
            }

            // In a real application, you would update the resource here
            _logger.LogInformation($"Received PUT request for ID {id}");

            return Ok(new { message = $"Resource {id} updated successfully", timestamp = DateTime.UtcNow });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            // In a real application, you would delete the resource here
            _logger.LogInformation($"Received DELETE request for ID {id}");

            return Ok(new { message = $"Resource {id} deleted successfully", timestamp = DateTime.UtcNow });
        }
    }
}