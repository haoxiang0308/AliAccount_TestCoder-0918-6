using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        // GET: api/randomlynamed
        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Random Item 1", Value = 999 },
                new { Id = 2, Name = "Random Item 2", Value = 888 },
                new { Id = 3, Name = "Random Item 3", Value = 777 }
            ];
            
            return Ok(items);
        }

        // GET: api/randomlynamed/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Random Item {id}", Value = id * 99 };
            
            if (item == null)
            {
                return NotFound();
            }
            
            return Ok(item);
        }

        // POST: api/randomlynamed
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            // In a real application, you would validate and process the input
            _logger.LogInformation("Creating a new random item");
            
            // Return a success response with the created item
            return Ok(new { Id = 4, Name = "Newly Created Random Item", Value = 666 });
        }

        // PUT: api/randomlynamed/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            // In a real application, you would validate and update the item
            _logger.LogInformation($"Updating random item with ID {id}");
            
            return Ok(new { Id = id, Name = $"Updated Random Item {id}", Value = id * 125 });
        }

        // DELETE: api/randomlynamed/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the item
            _logger.LogInformation($"Deleting random item with ID {id}");
            
            return NoContent();
        }
    }
}