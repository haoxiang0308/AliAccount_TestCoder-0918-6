using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        private static readonly string[] Categories = new[]
        {
            "Electronics", "Clothing", "Books", "Home & Garden", "Sports", "Toys", "Beauty", "Automotive", "Food", "Health"
        };

        private readonly ILogger<SampleDataController> _logger;

        public SampleDataController(ILogger<SampleDataController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IEnumerable<Product> Get()
        {
            return Enumerable.Range(1, 10).Select(index => new Product
            {
                Id = index,
                Name = $"Product {index}",
                Category = Categories[Random.Shared.Next(Categories.Length)],
                Price = Random.Shared.Next(10, 200),
                InStock = index % 3 != 0
            })
            .ToArray();
        }

        [HttpGet("{id}")]
        public Product Get(int id)
        {
            return new Product
            {
                Id = id,
                Name = $"Product {id}",
                Category = Categories[Random.Shared.Next(Categories.Length)],
                Price = Random.Shared.Next(10, 200),
                InStock = id % 3 != 0
            };
        }

        [HttpPost]
        public IActionResult Post([FromBody] Product product)
        {
            _logger.LogInformation($"Adding new product: {product.Name} with price {product.Price:C}");
            return Ok(new { message = "Product added successfully", product });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] Product product)
        {
            _logger.LogInformation($"Updating product with ID {id}");
            return Ok(new { message = $"Product {id} updated", product });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting product with ID {id}");
            return Ok(new { message = $"Product {id} deleted" });
        }
    }

    public class Product
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public string? Category { get; set; }
        public decimal Price { get; set; }
        public bool InStock { get; set; }
    }
}