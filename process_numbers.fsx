open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    // Example processing: calculate sum, average, and square each number
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let squared = List.map (fun x -> x * x) numbers
    
    (sum, average, squared)

// Generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    let nameLength = 8
    let fileName = 
        [| 1..nameLength |]
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String.Concat
    sprintf "%s%s" fileName extension

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let (sum, average, squared) = processNumbers numbers

printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Squared numbers: %A" squared

// Save results to a file with a random name
let fileName = generateRandomFileName ".txt"
let content = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nSquared numbers: %A" 
            numbers sum average squared

File.WriteAllText(fileName, content)

printfn "Results saved to: %s" fileName