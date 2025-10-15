open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    // Example processing: square each number and filter out odd results
    numbers
    |> List.map (fun x -> x * x)
    |> List.filter (fun x -> x % 2 = 0)

// Generate a random filename
let random = Random()
let fileName = sprintf "processed_numbers_%d.txt" (random.Next(10000, 99999))

// Example list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Display the results
printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers

// Save the processed numbers to a file with random name
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" originalNumbers processedNumbers
File.WriteAllText(fileName, content)

printfn "Results saved to file: %s" fileName