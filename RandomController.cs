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
            var random = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                CreatedAt = DateTime.UtcNow
            };
            return Ok(random);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomItem = new
            {
                Id = id,
                Name = $"Random Item {id}",
                CreatedAt = DateTime.UtcNow
            };
            
            return Ok(randomItem);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            var response = new
            {
                Id = new Random().Next(1, 1000),
                Data = data,
                CreatedAt = DateTime.UtcNow,
                Status = "Created"
            };
            
            return CreatedAtAction(nameof(GetById), new { id = response.Id }, response);
        }
    }
}