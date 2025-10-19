// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    let sum = List.sum numbers
    let average = if List.isEmpty numbers then 0.0 else (float sum) / (float (List.length numbers))
    let max = if List.isEmpty numbers then 0 else List.max numbers
    let min = if List.isEmpty numbers then 0 else List.min numbers
    
    (evenNumbers, oddNumbers, sum, average, max, min)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Process the numbers
let (even, odd, sum, avg, max, min) = processNumbers numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" even
printfn "Odd numbers: %A" odd
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" max
printfn "Minimum: %d" min

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Filter numbers greater than 10
let greaterThan10 = List.filter (fun x -> x > 10) numbers
printfn "Numbers greater than 10: %A" greaterThan10
