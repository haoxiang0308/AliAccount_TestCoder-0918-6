open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Example: square each number
    |> List.filter (fun x -> x > 10)  // Example: keep only numbers greater than 10 after squaring
    |> List.sort

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> String
    sprintf "%s%s" fileName extension

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Convert the results to a string
let resultString = 
    processedNumbers
    |> List.map string
    |> String.concat "\n"

// Generate a random filename with .txt extension
let fileName = generateRandomFileName ".txt"

// Write the results to the file
File.WriteAllText(fileName, resultString)

printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" fileName