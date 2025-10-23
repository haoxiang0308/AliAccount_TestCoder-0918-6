using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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
                Id = Guid.NewGuid(), 
                Value = new Random().Next(1, 100),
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
                Value = new Random().Next(1, 100),
                Description = $"Random value for ID {id}"
            };
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] InputModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var result = new {
                Id = new Random().Next(1, 1000),
                InputValue = model.Value,
                ProcessedValue = model.Value * 2,
                Status = "Created"
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] InputModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var result = new {
                Id = id,
                InputValue = model.Value,
                ProcessedValue = model.Value * 3,
                Status = "Updated"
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
                Status = "Deleted",
                Message = $"Resource with ID {id} has been deleted"
            };

            return Ok(result);
        }
    }

    public class InputModel
    {
        public int Value { get; set; }
    }
}