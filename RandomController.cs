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
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
                return BadRequest("Data cannot be null");

            _logger.LogInformation("Received POST request with data");
            
            var response = new { 
                Success = true, 
                Message = "Data received successfully", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");
                
            if (data == null)
                return BadRequest("Data cannot be null");

            _logger.LogInformation($"Received PUT request for ID {id}");
            
            var response = new { 
                Id = id,
                Success = true, 
                Message = $"Data for ID {id} updated successfully", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            _logger.LogInformation($"Received DELETE request for ID {id}");
            
            var response = new { 
                Id = id,
                Success = true, 
                Message = $"Data for ID {id} deleted successfully", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(response);
        }
    }
}