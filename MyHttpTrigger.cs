using System.IO;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.WebJobs;
using Microsoft.Azure.WebJobs.Extensions.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;

namespace MyFunctionApp
{
    public static class MyHttpTrigger
    {
        [FunctionName("MyHttpTrigger")]
        public static IActionResult Run(
            [HttpTrigger(AuthorizationLevel.Admin, "get", "post", Route = "data/{id?}")] HttpRequest req,
            string id,
            ILogger log)
        {
            log.LogInformation("C# HTTP trigger function processed a request with ID: {ID}", id);

            string name = req.Query["name"];

            string requestBody = new StreamReader(req.Body).ReadToEnd();
            dynamic data = JsonConvert.DeserializeObject(requestBody);
            name = name ?? data?.name;

            string responseMessage = string.IsNullOrEmpty(name)
                ? $"This HTTP triggered function executed successfully with ID: {id ?? "none"}. Pass a name in the query string or in the request body for a personalized response."
                : $"Hello {name}, your request ID is {id ?? "none"}. This HTTP triggered function executed successfully.";

            return new OkObjectResult(responseMessage);
        }
    }
}