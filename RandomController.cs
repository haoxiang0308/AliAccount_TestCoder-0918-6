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
                Id = new Random().Next(1, 100), 
                Name = "Random Item",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            _logger.LogInformation("Creating a new random item");
            
            var result = new {
                Id = new Random().Next(1, 1000),
                Created = true,
                Data = data,
                Timestamp = DateTime.UtcNow
            };
            
            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            _logger.LogInformation($"Updating random item with ID: {id}");
            
            var result = new {
                Id = id,
                Updated = true,
                Data = data,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            _logger.LogInformation($"Deleting random item with ID: {id}");
            
            var result = new {
                Id = id,
                Deleted = true,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(result);
        }
    }
}