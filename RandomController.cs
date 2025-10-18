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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Message = "This is a random value", 
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Value = new Random().NextDouble(), 
                Description = $"Random value for ID {id}" 
            };
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            var result = new RandomOutputModel
            {
                InputValue = input?.Value ?? 0,
                GeneratedValue = new Random().Next(1, 1000),
                Success = true,
                Message = "Random value generated successfully"
            };

            return CreatedAtAction(nameof(Get), new { id = result.GeneratedValue }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            var result = new RandomOutputModel
            {
                InputValue = input?.Value ?? 0,
                GeneratedValue = id, // Using the ID as the base
                Success = true,
                Message = $"Random value updated for ID {id}"
            };

            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Simulate deletion
            var result = new { 
                Id = id, 
                Deleted = true, 
                Message = $"Random item {id} was deleted" 
            };
            
            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public int Value { get; set; }
        public string? Description { get; set; }
    }

    public class RandomOutputModel
    {
        public int InputValue { get; set; }
        public int GeneratedValue { get; set; }
        public bool Success { get; set; }
        public string? Message { get; set; }
    }
}