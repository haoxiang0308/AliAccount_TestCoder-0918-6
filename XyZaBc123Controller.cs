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
            var randomNumbers = new int[5];
            var random = new Random();
            
            for (int i = 0; i < 5; i++)
            {
                randomNumbers[i] = random.Next(1, 100);
            }
            
            return Ok(randomNumbers);
        }

        // GET: api/random/single
        [HttpGet("single")]
        public IActionResult GetSingle()
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            
            return Ok(new { value = randomNumber });
        }

        // POST: api/random/generate
        [HttpPost("generate")]
        public IActionResult Generate([FromBody] RandomRequest request)
        {
            if (request == null || request.Count <= 0)
            {
                return BadRequest("Count must be greater than 0");
            }

            var random = new Random();
            var randomNumbers = new int[request.Count];
            
            for (int i = 0; i < request.Count; i++)
            {
                randomNumbers[i] = random.Next(request.MinValue ?? 1, request.MaxValue ?? 100);
            }
            
            return Ok(randomNumbers);
        }
    }

    public class RandomRequest
    {
        public int Count { get; set; }
        public int? MinValue { get; set; }
        public int? MaxValue { get; set; }
    }
}