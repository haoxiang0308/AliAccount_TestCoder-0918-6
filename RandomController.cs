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
            var randomValues = new[]
            {
                new { Id = 1, Name = "Item 1", Value = 100 },
                new { Id = 2, Name = "Item 2", Value = 200 },
                new { Id = 3, Name = "Item 3", Value = 300 }
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var item = new { Id = id, Name = $"Item {id}", Value = id * 100 };
            
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] dynamic item)
        {
            if (item == null)
                return BadRequest("Item cannot be null");

            // Simulate creating an item
            var newItem = new { 
                Id = new Random().Next(100, 1000), 
                Name = item.Name?.ToString() ?? "New Item", 
                Value = item.Value?.ToString() ?? "0" 
            };
            
            _logger.LogInformation($"Created new item with ID: {newItem.Id}");
            
            return CreatedAtAction(nameof(GetById), new { id = newItem.Id }, newItem);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] dynamic item)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");
                
            if (item == null)
                return BadRequest("Item cannot be null");

            var updatedItem = new { 
                Id = id, 
                Name = item.Name?.ToString() ?? "Updated Item", 
                Value = item.Value?.ToString() ?? "0" 
            };
            
            _logger.LogInformation($"Updated item with ID: {updatedItem.Id}");
            
            return Ok(updatedItem);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation($"Deleted item with ID: {id}");
            
            return NoContent();
        }
    }
}