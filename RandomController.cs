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
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Sample Data",
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomData = new
            {
                Id = id,
                Name = $"Item {id}",
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            return CreatedAtAction(nameof(GetById), new { id = new Random().Next(1, 100) }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return NoContent();
        }
    }
}