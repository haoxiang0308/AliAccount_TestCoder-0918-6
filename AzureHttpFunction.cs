using System.IO;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.WebJobs;
using Microsoft.Azure.WebJobs.Extensions.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;

namespace MyAzureFunctions
{
    public static class AzureHttpFunction
    {
        [FunctionName("AzureHttpFunction")]
        public static async System.Threading.Tasks.Task<IActionResult> Run(
            [HttpTrigger(AuthorizationLevel.Anonymous, "get", "post", "put", "delete", Route = "myroute")] HttpRequest req,
            ILogger log)
        {
            log.LogInformation("Azure HTTP trigger function processed a request.");

            string name = req.Query["name"];

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic data = JsonConvert.DeserializeObject(requestBody);
            name = name ?? data?.name;

            string responseMessage = string.IsNullOrEmpty(name)
                ? "Welcome to Azure Functions! Pass a name in the query string or in the request body for a personalized response."
                : $"Greetings, {name}! Your Azure Function executed successfully.";

            return new OkObjectResult(responseMessage);
        }
    }
}